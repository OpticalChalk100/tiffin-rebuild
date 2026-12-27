/// Per-shift, per-customer pricing policy
/// Prices are set per shift by the provider and are fixed for a given shift
/// once the billing cycle begins. price_snapshot captures the price at order time.
enum Shift { morning, noon, night }

class PricingPolicy {
  final Map<Shift, int> shiftPrices; // prices in cents
  final int advancePaymentDay; // day of month for advance payment (1-31)

  PricingPolicy({
    required this.shiftPrices,
    required this.advancePaymentDay,
  }) : assert(advancePaymentDay >= 1 && advancePaymentDay <= 31);

  int getPrice(Shift shift) => shiftPrices[shift] ?? 0;

  /// Calculate total for [quantity] tiffins at given [shift]
  int totalCost(Shift shift, int quantity) => getPrice(shift) * quantity;

  /// Returns whether the given shift is currently locked (past cutoff)
  bool isShiftLocked(Shift shift, {required int currentHourISt, required int currentMinuteISt}) {
    // Cutoffs are defined per provider in ProviderSettings
    // This is a pure policy check - actual cutoff comparison done by service layer
    return false; // placeholder - actual logic depends on provider settings
  }
}
