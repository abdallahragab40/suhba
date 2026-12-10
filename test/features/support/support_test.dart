import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/support/data/device_support_store.dart';
import 'package:suhba/features/support/domain/support_store.dart';
import 'package:suhba/features/support/presentation/support_tile.dart';

import '../../helpers/app_harness.dart';

class _Store extends Fake implements InAppPurchase {
  final updates = StreamController<List<PurchaseDetails>>.broadcast();
  final finished = <String>[];
  var touched = false;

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
  }) async => true;

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async =>
      finished.add(purchase.productID);

  void tell(PurchaseStatus status, {String id = 'suhba_support_1'}) =>
      updates.add([
        PurchaseDetails(
          productID: id,
          verificationData: PurchaseVerificationData(
            localVerificationData: '',
            serverVerificationData: '',
            source: '',
          ),
          transactionDate: null,
          status: status,
        ),
      ]);
}

class _Gifts implements SupportStore {
  _Gifts(this.offered, {this.outcome = SupportOutcome.paid});
  final List<SupportGift> offered;
  SupportOutcome outcome;
  final given = <String>[];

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
    String? unfinished() => settings.getString(SettingsKeys.supportUnfinished);

    setUp(() {
      // The App Store's path; Google Play's needs the plugin itself.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      store = _Store();
      settings = MemorySettingsStore();
      support = DeviceSupportStore(settings, store: store);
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
      expect(unfinished(), '1');

      final later = _Store();
      await DeviceSupportStore(settings, store: later).resume();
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
