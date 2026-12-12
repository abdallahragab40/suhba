import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart'
    show InAppPurchasePlatformAddition;
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/support/data/device_support_store.dart';
import 'package:suhba/features/support/domain/support_store.dart';
import 'package:suhba/features/support/presentation/support_tile.dart';

import '../../helpers/app_harness.dart';

class _Store extends Fake implements InAppPurchase {
  final updates = StreamController<List<PurchaseDetails>>.broadcast();
  final finished = <String>[];
  final bought = <String>[];
  var touched = false;

  /// What opening the payment sheet does.
  Future<bool> Function() open = () async => true;

  @override
  T getPlatformAddition<T extends InAppPurchasePlatformAddition?>() =>
      _PlayAddition(finished) as T;

  @override
  Stream<List<PurchaseDetails>> get purchaseStream {
    touched = true;
    return updates.stream;
  }

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) async =>
      ProductDetailsResponse(
        productDetails: [
          for (final (id, price) in [
            ('suhba_support_2', 250.0),
            ('suhba_support_1', 100.0),
          ])
            ProductDetails(
              id: id,
              title: '',
              description: '',
              price: 'EGP $price',
              rawPrice: price,
              currencyCode: 'EGP',
            ),
        ],
        notFoundIDs: const [],
      );

  @override
  Future<bool> buyConsumable({
    required PurchaseParam purchaseParam,
    bool autoConsume = true,
  }) {
    bought.add(purchaseParam.productDetails.id);
    return open();
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async =>
      finished.add(purchase.productID);

  void tell(
    PurchaseStatus status, {
    String id = 'suhba_support_1',
    String? purchase,
  }) => updates.add([
    PurchaseDetails(
      productID: id,
      purchaseID: purchase,
      verificationData: PurchaseVerificationData(
        localVerificationData: '',
        serverVerificationData: purchase ?? '',
        source: '',
      ),
      transactionDate: null,
      status: status,
    ),
  ]);
}

/// Google Play's consuming of a gift.
class _PlayAddition extends Fake
    implements InAppPurchaseAndroidPlatformAddition {
  _PlayAddition(this.finished);
  final List<String> finished;

  @override
  Future<BillingResultWrapper> consumePurchase(PurchaseDetails purchase) async {
    finished.add(purchase.productID);
    return const BillingResultWrapper(responseCode: BillingResponse.ok);
  }
}

class _Gifts implements SupportStore {
  _Gifts(this.offered, {this.outcome = SupportOutcome.paid});
  final List<SupportGift> offered;
  SupportOutcome outcome;
  final given = <String>[];

  @override
  bool waiting = false;

  @override
  Future<SupportOutcome> recheck() async => outcome;

  @override
  Future<List<SupportGift>> gifts() async => offered;

  @override
  Future<SupportOutcome> give(SupportGift gift) async {
    given.add(gift.id);
    return outcome;
  }
}

void main() {
  group('the store', () {
    late _Store store;
    late MemorySettingsStore settings;
    late DeviceSupportStore support;
    late List<HeldGift> held;
    late DateTime now;
    const first = 'suhba_support_1';
    const second = 'suhba_support_2';

    /// The app started (again) with the same saved settings.
    DeviceSupportStore launch(_Store store) => DeviceSupportStore(
      settings,
      store: store,
      held: () async => held,
      clock: () => now,
    );
    HeldGift holds(String id, {required bool paid, String key = 'a'}) => (
      giftId: id,
      key: key,
      paid: paid,
      finish: () async => store.finished.add(id),
    );
    String? unfinished() => settings.getString(SettingsKeys.supportUnfinished);

    setUp(() {
      // The App Store's path; Google Play's needs the plugin itself.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      store = _Store();
      settings = MemorySettingsStore();
      held = [];
      now = DateTime(2026, 12, 12);
      support = launch(store);
    });
    tearDown(() async {
      debugDefaultTargetPlatformOverride = null;
      await store.updates.close();
    });

    Future<SupportOutcome> give(PurchaseStatus status, {String? id}) async {
      final outcome = support.give((await support.gifts()).first);
      await pumpEventQueue();
      expect(unfinished(), '1');
      store.tell(status, id: id ?? 'suhba_support_1');
      return outcome;
    }

    test('offers the gifts, cheapest first', () async {
      expect((await support.gifts()).map((g) => g.price), [
        'EGP 100.0',
        'EGP 250.0',
      ]);
    });

    test('a paid gift is finished with the store', () async {
      expect(await give(PurchaseStatus.purchased), SupportOutcome.paid);
      expect(store.finished, ['suhba_support_1']);
      expect(unfinished(), '');
    });

    test('closing the payment sheet ends it, as Google Play says it', () async {
      expect(
        await give(PurchaseStatus.canceled, id: ''),
        SupportOutcome.cancelled,
      );
      expect(store.finished, isEmpty);
      expect(unfinished(), '');
    });

    test('a pending gift is finished at a later launch', () async {
      expect(await give(PurchaseStatus.pending), SupportOutcome.pending);
      expect(unfinished(), startsWith('$first|'));

      final later = _Store();
      await launch(later).resume();
      later.tell(PurchaseStatus.purchased);
      await pumpEventQueue();
      expect(later.finished, ['suhba_support_1']);
      expect(unfinished(), '');
      await later.updates.close();
    });

    test('a launch with nothing unfinished leaves the store alone', () async {
      await support.resume();
      expect(store.touched, isFalse);
    });

    for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
      group('on ${platform.name}, while a gift is pending', () {
        late SupportGift a;
        late SupportGift b;

        setUp(() async {
          debugDefaultTargetPlatformOverride = platform;
          [a, b] = await support.gifts();
          final giving = support.give(a);
          await pumpEventQueue();
          store.tell(PurchaseStatus.pending, purchase: 'a');
          expect(await giving, SupportOutcome.pending);
          // Only Google Play lists what is still waiting for its payment.
          if (platform == TargetPlatform.android) {
            held = [holds(first, paid: false)];
          }
          expect(store.bought, [first]);
          expect(support.waiting, isTrue);
        });

        test('another is not opened, and the first settles alone', () async {
          var answer = await support.give(b);
          expect(answer, SupportOutcome.pending);
          expect(store.bought, [first], reason: 'no second payment sheet');

          held = [];
          store.tell(PurchaseStatus.purchased, purchase: 'a');
          await pumpEventQueue();
          expect(store.finished, [first]);
          expect(unfinished(), '');
          expect(support.waiting, isFalse);
          expect(await support.recheck(), SupportOutcome.paid);

          // The next gift is answered by its own result only.
          final giving = support.give(b);
          await pumpEventQueue();
          expect(store.bought, [first, second]);
          store.tell(PurchaseStatus.purchased, purchase: 'a');
          await pumpEventQueue();
          expect(support.waiting, isTrue, reason: 'the first, told again');
          store.tell(PurchaseStatus.canceled, id: second);
          answer = await giving;
          expect(answer, SupportOutcome.cancelled);
          expect(store.finished, [first]);
        });

        test('cancelling another keeps the first for a relaunch', () async {
          expect(await support.give(b), SupportOutcome.pending);
          store
            ..tell(PurchaseStatus.canceled, id: second)
            ..tell(PurchaseStatus.canceled, id: '');
          await pumpEventQueue();
          expect(unfinished(), startsWith('$first|'));

          final again = launch(_Store());
          await again.resume();
          expect(again.waiting, isTrue);
          await again.gifts();
          expect(await again.give(b), SupportOutcome.pending);

          held = [holds(first, paid: true)];
          expect(await again.recheck(), SupportOutcome.paid);
          expect(await again.recheck(), SupportOutcome.paid);
          expect(store.finished, [first], reason: 'finished once');
          expect(unfinished(), '');
        });

        test('the same gift again is not taken for the first', () async {
          held = [];
          store.tell(PurchaseStatus.purchased, purchase: 'a');
          await pumpEventQueue();

          var answered = false;
          final giving = support.give(a);
          unawaited(giving.then((_) => answered = true));
          await pumpEventQueue();
          store.tell(PurchaseStatus.purchased, purchase: 'a');
          await pumpEventQueue();
          expect(answered, isFalse);
          expect(store.finished, [first]);

          store.tell(PurchaseStatus.purchased, purchase: 'b');
          expect(await giving, SupportOutcome.paid);
          expect(store.finished, [first, first]);
          expect(unfinished(), '');
        });

        test('no connection to the store is no news', () async {
          final offline = DeviceSupportStore(
            settings,
            store: _Store(),
            held: () async => throw StateError('offline'),
            clock: () => now,
          );
          await offline.resume();
          expect(await offline.recheck(), SupportOutcome.pending);
          expect(unfinished(), startsWith('$first|'));
        });
      });
    }

    test('Google Play says when a pending gift came to nothing', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      expect(await give(PurchaseStatus.pending), SupportOutcome.pending);
      held = [];
      expect(await support.recheck(), SupportOutcome.failed);
      expect(support.waiting, isFalse);
      expect(unfinished(), '');
    });

    test('the App Store does not, so a request left for days lets go; paid '
        'after all, it is still finished', () async {
      expect(await give(PurchaseStatus.pending), SupportOutcome.pending);
      now = now.add(const Duration(days: 1));
      expect(support.waiting, isTrue);
      now = now.add(const Duration(days: 1));
      expect(support.waiting, isFalse);
      expect(unfinished(), isNot(''), reason: 'still looked for at launch');

      final giving = support.give((await support.gifts()).last);
      await pumpEventQueue();
      store.tell(PurchaseStatus.purchased, purchase: 'a');
      await pumpEventQueue();
      expect(store.finished, [first]);
      expect(support.waiting, isTrue, reason: 'the second has no answer yet');
      store.tell(PurchaseStatus.canceled, id: second);
      expect(await giving, SupportOutcome.cancelled);
      expect(unfinished(), '');
    });

    test('a payment sheet that never opens leaves nothing behind', () async {
      final gift = (await support.gifts()).first;
      store.open = () async =>
          throw PlatformException(code: 'storekit2_failed_to_fetch_product');
      expect(await support.give(gift), SupportOutcome.failed);
      expect(unfinished(), '');

      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      store.open = () async => false;
      expect(await support.give(gift), SupportOutcome.failed);
      expect(unfinished(), '');
      expect(support.waiting, isFalse);
    });

    test('a payment that breaks off is looked for at the next launch, and '
        'does not stop another', () async {
      final gift = (await support.gifts()).first;
      store.open = () async => throw PlatformException(code: 'networkError');
      expect(await support.give(gift), SupportOutcome.failed);
      expect(unfinished(), '1');
      expect(support.waiting, isFalse);

      held = [holds(first, paid: true)];
      await launch(_Store()).resume();
      expect(store.finished, [first]);
      expect(unfinished(), '');
    });

    test('a late answer can be asked for', () async {
      final giving = support.give((await support.gifts()).first);
      await pumpEventQueue();
      expect(await support.recheck(), SupportOutcome.pending);
      held = [holds(first, paid: true)];
      expect(await support.recheck(), SupportOutcome.paid);
      expect(await giving, SupportOutcome.paid);
      // The store's own word, when it comes, changes nothing.
      store.tell(PurchaseStatus.purchased, purchase: 'a');
      await pumpEventQueue();
      expect(store.finished, [first]);
    });

    test(
      'a gift paid but not finished is finished at the next launch',
      () async {
        final giving = support.give((await support.gifts()).first);
        await pumpEventQueue();
        held = [
          (
            giftId: first,
            key: 'a',
            paid: true,
            finish: () async => throw StateError('offline'),
          ),
        ];
        expect(await support.recheck(), SupportOutcome.paid);
        expect(await giving, SupportOutcome.paid);
        expect(unfinished(), '1');

        held = [holds(first, paid: true)];
        await launch(_Store()).resume();
        expect(store.finished, [first]);
        expect(unfinished(), '');
      },
    );
  });

  testApp('a gift is given from Settings', (tester) async {
    final store = _Gifts([
      (id: 'a', price: 'EGP 99.99'),
      (id: 'b', price: 'EGP 249.99'),
    ], outcome: SupportOutcome.failed);
    await AppUnderTest(
      location: AppRoutes.settings,
      overrides: [supportStoreProvider.overrideWithValue(store)],
    ).pump(tester);
    await tester.scrollUntilVisible(
      find.text('ادعم صُحبة'),
      300,
      scrollable: find.byType(Scrollable).hitTestable().first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('ادعم صُحبة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('EGP 249.99'));
    await tester.tap(find.text('قدّم هدية'));
    await tester.pumpAndSettle();
    expect(store.given, ['b']);
    expect(find.text('لم يكتمل الدفع. حاول مرّة أخرى.'), findsOneWidget);

    store.outcome = SupportOutcome.paid;
    await tester.tap(find.text('قدّم هدية'));
    await tester.pumpAndSettle();
    expect(find.textContaining('جزاك الله خيرًا'), findsOneWidget);
    expect(find.text('قدّم هدية'), findsNothing);
  });

  testApp('a pending gift is shown as such, and no other can be given', (
    tester,
  ) async {
    final store = _Gifts([
      (id: 'a', price: 'EGP 99.99'),
      (id: 'b', price: 'EGP 249.99'),
    ], outcome: SupportOutcome.pending)..waiting = true;
    await AppUnderTest(
      location: AppRoutes.settings,
      overrides: [supportStoreProvider.overrideWithValue(store)],
    ).pump(tester);
    await tester.scrollUntilVisible(
      find.text('ادعم صُحبة'),
      300,
      scrollable: find.byType(Scrollable).hitTestable().first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('ادعم صُحبة'));
    await tester.pumpAndSettle();
    expect(find.textContaining('لم يؤكّد المتجر الدفع بعد'), findsOneWidget);
    expect(find.text('قدّم هدية'), findsNothing);

    await tester.tap(find.text('تحقّق من حالة الدفع'));
    await tester.pumpAndSettle();
    expect(find.textContaining('لم يؤكّد المتجر الدفع بعد'), findsOneWidget);

    store.outcome = SupportOutcome.paid;
    await tester.tap(find.text('تحقّق من حالة الدفع'));
    await tester.pumpAndSettle();
    expect(find.textContaining('جزاك الله خيرًا'), findsOneWidget);
    expect(store.given, isEmpty);
  });

  testApp('Settings says nothing of support while the store has no gifts', (
    tester,
  ) async {
    await AppUnderTest(
      location: AppRoutes.settings,
      overrides: [supportStoreProvider.overrideWithValue(_Gifts(const []))],
    ).pump(tester);
    // To the end of the list, where the tile would be.
    for (var i = 0; i < 3; i++) {
      await tester.drag(find.byType(ListView).last, const Offset(0, -3000));
      await tester.pumpAndSettle();
    }
    expect(find.byType(SupportTile), findsOneWidget);
    expect(find.text('ادعم صُحبة'), findsNothing);
  });
}
