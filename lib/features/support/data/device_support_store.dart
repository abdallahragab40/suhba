import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/support/domain/support_store.dart';

/// [SupportStore] over Google Play and the App Store. The store's own app or
/// system service makes the connection: this app has no Internet access.
///
/// The gifts are consumable products created in both store consoles with
/// [productIds]. Nothing about support is shown until they exist.
class DeviceSupportStore implements SupportStore {
  DeviceSupportStore(this._settings, {InAppPurchase? store})
    : _injected = store;

  static const productIds = {
    'suhba_support_1',
    'suhba_support_2',
    'suhba_support_3',
    'suhba_support_4',
  };

  final SettingsStore _settings;
  final InAppPurchase? _injected;
  // Created on first use: most launches never need the store.
  late final InAppPurchase _store = _injected ?? InAppPurchase.instance;
  // Lives as long as the app.
  // ignore: cancel_subscriptions
  StreamSubscription<List<PurchaseDetails>>? _updates;
  Map<String, ProductDetails> _products = {};
  Completer<SupportOutcome>? _giving;

  static bool get _android => defaultTargetPlatform == TargetPlatform.android;

  /// Finishes a gift whose payment settled while the app was closed; Google
  /// Play would refund it after three days. Does nothing, and does not touch
  /// the store, unless a gift was left unfinished.
  Future<void> resume() async {
    if (_settings.getString(SettingsKeys.supportUnfinished) != '1') return;
    try {
      _listen(); // The App Store reports unfinished gifts to a listener.
      if (!_android) return;
      final past = await _store
          .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
          .queryPastPurchases();
      if (past.error != null) return;
      var waiting = false;
      for (final gift in past.pastPurchases) {
        if (gift.status == PurchaseStatus.pending) {
          waiting = true;
        } else {
          await _finish(gift);
        }
      }
      if (!waiting) await _mark(unfinished: false);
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
    if (product == null || _giving != null) return SupportOutcome.failed;
    final giving = _giving = Completer<SupportOutcome>();
    try {
      _listen();
      await _mark(unfinished: true);
      final opened = await _store.buyConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
        // On Android [_finish] consumes it, also after a restart.
        autoConsume: !_android,
      );
      return opened ? await giving.future : SupportOutcome.failed;
    } on Object {
      return SupportOutcome.failed;
    } finally {
      _giving = null;
    }
  }

  void _listen() => _updates ??= _store.purchaseStream.listen(
    _onUpdates,
    onError: (Object _) => _answer(SupportOutcome.failed),
  );

  Future<void> _onUpdates(List<PurchaseDetails> updates) async {
    for (final update in updates) {
      switch (update.status) {
        case PurchaseStatus.purchased || PurchaseStatus.restored:
          // Google Play reports an empty update as purchased.
          if (update.productID.isEmpty) continue;
          try {
            await _finish(update);
            await _mark(unfinished: false);
          } on Object {
            // Paid all the same; finished at the next launch.
          }
          _answer(SupportOutcome.paid);
        case PurchaseStatus.pending:
          _answer(SupportOutcome.pending);
        case PurchaseStatus.canceled:
          await _mark(unfinished: false);
          _answer(SupportOutcome.cancelled);
        case PurchaseStatus.error:
          _answer(SupportOutcome.failed);
      }
    }
  }

  void _answer(SupportOutcome outcome) {
    final giving = _giving;
    if (giving != null && !giving.isCompleted) giving.complete(outcome);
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

  Future<void> _mark({required bool unfinished}) => _settings.setString(
    SettingsKeys.supportUnfinished,
    unfinished ? '1' : '',
  );
}
