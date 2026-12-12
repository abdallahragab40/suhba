import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/store_kit_2_wrappers.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/support/domain/support_store.dart';

/// A gift the store still holds for this app: [paid] but not finished, or
/// waiting for its payment. [key] tells one purchase from another, also of
/// the same gift.
typedef HeldGift = ({
  String giftId,
  String key,
  bool paid,
  Future<void> Function() finish,
});

/// [SupportStore] over Google Play and the App Store. The store's own app or
/// system service makes the connection: this app has no Internet access.
///
/// The gifts are consumable products created in both store consoles with
/// [productIds]. Nothing about support is shown until they exist.
///
/// One payment at a time. What is unresolved is kept in
/// [SettingsKeys.supportUnfinished], so that it outlives the app:
///
/// - empty: nothing;
/// - `1`: a payment was opened and its end is not known. The store is asked
///   at each launch, but a new gift may be given;
/// - `<gift>|<milliseconds>`: the store said, at that time, that the gift is
///   waiting for its payment. No other gift may be given until it settles.
class DeviceSupportStore implements SupportStore {
  DeviceSupportStore(
    this._settings, {
    InAppPurchase? store,
    @visibleForTesting Future<List<HeldGift>> Function()? held,
    this._clock = DateTime.now,
  }) : _injected = store,
       _injectedHeld = held;

  static const productIds = {
    'suhba_support_1',
    'suhba_support_2',
    'suhba_support_3',
    'suhba_support_4',
  };

  /// The App Store never says that a parent declined, and drops a request
  /// left unanswered for a day. After this a waiting gift no longer holds up
  /// another; if it is paid after all, it is still finished.
  static const _appStoreWait = Duration(days: 2);

  static const _unknown = '1';

  final SettingsStore _settings;
  final InAppPurchase? _injected;
  final Future<List<HeldGift>> Function()? _injectedHeld;
  final DateTime Function() _clock;
  // Created on first use: most launches never need the store.
  late final InAppPurchase _store = _injected ?? InAppPurchase.instance;
  // Lives as long as the app.
  // ignore: cancel_subscriptions
  StreamSubscription<List<PurchaseDetails>>? _updates;
  Map<String, ProductDetails> _products = {};

  bool _starting = false;
  _Attempt? _attempt;

  /// Purchases already finished: the store may report one more than once.
  final _settled = <String>{};

  /// The gift last given or waited for has been paid.
  bool _paid = false;

  static bool get _android => defaultTargetPlatform == TargetPlatform.android;

  String get _stored =>
      _settings.getString(SettingsKeys.supportUnfinished) ?? '';

  Future<void> _write(String value) async {
    if (value == _stored) return;
    await _settings.setString(SettingsKeys.supportUnfinished, value);
  }

  /// The gift the store is waiting to be paid for, if any.
  String? get _waitingFor {
    final parts = _stored.split('|');
    if (parts.length != 2) return null;
    final since = int.tryParse(parts.last) ?? 0;
    final waited = Duration(
      milliseconds: _clock().millisecondsSinceEpoch - since,
    ).abs();
    // Google Play says when a payment is called off; the App Store does not.
    return _android || waited < _appStoreWait ? parts.first : null;
  }

  Future<void> _wait(String giftId) async {
    if (_waitingFor == giftId) return;
    await _write('$giftId|${_clock().millisecondsSinceEpoch}');
  }

  @override
  bool get waiting => _starting || _attempt != null || _waitingFor != null;

  /// Finishes a gift whose payment settled while the app was closed; Google
  /// Play would refund it after three days. Does nothing, and does not touch
  /// the store, unless a gift was left unfinished.
  Future<void> resume() async {
    if (_stored.isEmpty) return;
    try {
      await _check();
    } on Object {
      // Tried again at the next launch.
    }
  }

  @override
  Future<List<SupportGift>> gifts() async {
    try {
      if (!await _store.isAvailable()) return const [];
      await resume();
      final found = await _store.queryProductDetails(productIds);
      _products = {for (final p in found.productDetails) p.id: p};
    } on Object {
      return const [];
    }
    final sorted = _products.values.toList()
      ..sort((a, b) => a.rawPrice.compareTo(b.rawPrice));
    return [for (final p in sorted) (id: p.id, price: p.price)];
  }

  @override
  Future<SupportOutcome> give(SupportGift gift) async {
    final product = _products[gift.id];
    if (product == null) return SupportOutcome.failed;
    if (_starting || _attempt != null) return SupportOutcome.pending;
    _starting = true;
    final _Attempt attempt;
    try {
      // Whatever was left over is settled first, so that it is not taken for
      // this gift.
      await resume();
      if (_waitingFor != null) return SupportOutcome.pending;
      _paid = false;
      attempt = _attempt = _Attempt(gift.id, before: _stored);
    } finally {
      _starting = false;
    }
    try {
      _listen();
      await _write(_unknown);
      final opened = await _store.buyConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
        // On Android [_finish] consumes it, also after a restart.
        autoConsume: !_android,
      );
      if (!opened) await _fail(attempt, opened: false);
    } on PlatformException catch (e) {
      // The plugin's own codes: it stopped before the payment sheet.
      await _fail(attempt, opened: !e.code.startsWith('storekit'));
    } on Object {
      await _fail(attempt, opened: true);
    }
    return attempt.outcome;
  }

  @override
  Future<SupportOutcome> recheck() async {
    try {
      await _check();
    } on Object {
      // The store cannot be reached: no news.
    }
    if (_paid) return SupportOutcome.paid;
    return waiting ? SupportOutcome.pending : SupportOutcome.failed;
  }

  /// Ends [attempt] without a payment. If the payment sheet never [opened],
  /// nothing of it is left to recover.
  Future<void> _fail(_Attempt attempt, {required bool opened}) async {
    if (_attempt != attempt) return;
    _attempt = null;
    try {
      if (!opened) await _write(attempt.before);
      // A purchase of the same gift left unfinished refuses another.
      await _check();
    } on Object {
      // Asked again at the next launch or the next gift.
    }
    attempt.end(SupportOutcome.failed);
  }

  void _listen() => _updates ??= _store.purchaseStream.listen(
    _onUpdates,
    onError: (Object _) {
      if (_attempt case final attempt?) {
        unawaited(_fail(attempt, opened: true));
      }
    },
  );

  /// Asks the store what it holds, and finishes what is paid.
  Future<void> _check() async {
    _listen(); // The App Store also reports unfinished gifts to a listener.
    final known = _stored;
    final held = await (_injectedHeld ?? _heldByStore)();
    for (final gift in held.where((g) => g.paid)) {
      await _settle(gift);
    }
    // Only Google Play also lists the gifts still waiting for their payment,
    // and so only there does a missing one mean that it was called off.
    if (!_android) return;
    final left = held.where((g) => !_settled.contains(g.key));
    final pending = left.where((g) => !g.paid).firstOrNull;
    if (pending != null) {
      await _pending(pending.giftId);
    } else if (left.isEmpty && _attempt == null && _stored == known) {
      await _write('');
    }
  }

  Future<List<HeldGift>> _heldByStore() async {
    if (!_android) {
      return [
        for (final t in await SK2Transaction.unfinishedTransactions())
          if (productIds.contains(t.productId))
            (
              giftId: t.productId,
              key: t.id,
              paid: true,
              finish: () => SK2Transaction.finish(int.parse(t.id)),
            ),
      ];
    }
    final past = await _store
        .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
        .queryPastPurchases();
    if (past.error case final error?) throw StateError(error.message);
    return [for (final gift in past.pastPurchases) _held(gift)];
  }

  HeldGift _held(PurchaseDetails gift) => (
    giftId: gift.productID,
    // Google Play may leave out the order number; its token is always there.
    key: _android
        ? gift.verificationData.serverVerificationData
        : gift.purchaseID ?? '',
    paid: gift.status != PurchaseStatus.pending,
    finish: () => _finish(gift),
  );

  Future<void> _onUpdates(List<PurchaseDetails> updates) async {
    for (final update in updates) {
      // Google Play leaves the gift out when its payment sheet is closed or
      // fails; that can only be the one just opened.
      final attempt = _attempt;
      final own =
          attempt != null &&
          (update.productID.isEmpty || update.productID == attempt.giftId);
      switch (update.status) {
        case PurchaseStatus.purchased || PurchaseStatus.restored:
          // Google Play reports an empty update as purchased.
          if (update.productID.isNotEmpty) await _settle(_held(update));
        case PurchaseStatus.pending:
          if (update.productID.isNotEmpty) await _pending(update.productID);
        case PurchaseStatus.canceled:
          if (!own) continue;
          _attempt = null;
          await _write(attempt.before);
          attempt.end(SupportOutcome.cancelled);
        case PurchaseStatus.error:
          if (own) await _fail(attempt, opened: true);
      }
    }
  }

  /// The store is waiting for [giftId] to be paid.
  Future<void> _pending(String giftId) async {
    final attempt = _attempt;
    if (attempt != null && attempt.giftId != giftId) return;
    _attempt = null;
    await _wait(giftId);
    attempt?.end(SupportOutcome.pending);
  }

  /// Finishes a paid gift, and answers only the attempt that it belongs to.
  Future<void> _settle(HeldGift gift) async {
    if (gift.key.isNotEmpty && !_settled.add(gift.key)) return;
    var finished = true;
    try {
      await gift.finish();
    } on Object {
      // Paid all the same; finished at the next launch.
      finished = false;
      _settled.remove(gift.key);
    }
    final attempt = _attempt;
    if (attempt != null && attempt.giftId == gift.giftId) {
      _attempt = null;
      _paid = true;
      await _write(finished ? attempt.before : _unknown);
      attempt.end(SupportOutcome.paid);
    } else if (attempt != null) {
      // An older gift: nothing is left of it once this attempt ends.
      if (finished) attempt.before = '';
    } else if (_waitingFor == null || _waitingFor == gift.giftId) {
      _paid = true;
      await _write(finished ? '' : _unknown);
    }
  }

  Future<void> _finish(PurchaseDetails gift) async {
    if (!_android) return _store.completePurchase(gift);
    final result = await _store
        .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
        .consumePurchase(gift);
    if (result.responseCode != BillingResponse.ok) {
      throw StateError('not consumed: ${result.responseCode}');
    }
  }
}

/// A payment opened by the reader, until the store answers for it.
class _Attempt {
  _Attempt(this.giftId, {required this.before});

  final String giftId;

  /// What was unfinished before it, to return to when it ends.
  String before;

  final _answer = Completer<SupportOutcome>();
  Future<SupportOutcome> get outcome => _answer.future;

  void end(SupportOutcome outcome) {
    if (!_answer.isCompleted) _answer.complete(outcome);
  }
}
