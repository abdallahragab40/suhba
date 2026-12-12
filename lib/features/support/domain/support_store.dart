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

  /// Whether an earlier gift is still unresolved. Until it is, [give] opens
  /// no second payment.
  bool get waiting;

  /// Opens the store's payment for [gift] and answers for that gift only.
  /// While [waiting], opens nothing and answers [SupportOutcome.pending].
  Future<SupportOutcome> give(SupportGift gift);

  /// Asks the store again about the gift it was [waiting] for:
  /// [SupportOutcome.paid] once it is paid, [SupportOutcome.pending] while
  /// there is no news, [SupportOutcome.failed] if it came to nothing.
  Future<SupportOutcome> recheck();
}
