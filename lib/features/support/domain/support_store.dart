/// An optional gift, as the store sells it: [price] is the store's own text
/// in the reader's currency. It unlocks nothing.
typedef SupportGift = ({String id, String price});

enum SupportOutcome {
  paid,
  cancelled,

  /// The store is still waiting for the payment, or for a parent's approval.
  pending,
  failed,
}

/// Gifts to the developer, paid through the device's store.
abstract interface class SupportStore {
  /// The gifts on offer, cheapest first; empty if the store has none or
  /// cannot be reached.
  Future<List<SupportGift>> gifts();

  Future<SupportOutcome> give(SupportGift gift);
}
