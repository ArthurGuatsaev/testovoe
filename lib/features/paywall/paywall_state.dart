import 'models/subscription_plan.dart';

enum PaywallStatus { initial, purchasing, purchased, closed }

final class PaywallState {
  const PaywallState({
    this.selectedPlan = SubscriptionPlan.yearly,
    this.status = PaywallStatus.initial,
  });

  final SubscriptionPlan selectedPlan;
  final PaywallStatus status;

  bool get isPurchasing => status == PaywallStatus.purchasing;

  PaywallState copyWith({
    SubscriptionPlan? selectedPlan,
    PaywallStatus? status,
  }) {
    return PaywallState(
      selectedPlan: selectedPlan ?? this.selectedPlan,
      status: status ?? this.status,
    );
  }
}
