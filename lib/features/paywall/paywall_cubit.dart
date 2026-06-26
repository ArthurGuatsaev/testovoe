import 'package:bloc/bloc.dart';

import '../../services/subscription/subscription_service.dart';
import 'models/subscription_plan.dart';
import 'paywall_state.dart';

final class PaywallCubit extends Cubit<PaywallState> {
  PaywallCubit(this._subscriptionService) : super(const PaywallState());

  final SubscriptionService _subscriptionService;

  void selectPlan(SubscriptionPlan plan) {
    if (state.isPurchasing) {
      return;
    }

    emit(state.copyWith(selectedPlan: plan));
  }

  void closePaywall() {
    if (state.isPurchasing) {
      return;
    }

    emit(state.copyWith(status: PaywallStatus.closed));
  }

  Future<void> purchaseSubscription() async {
    if (state.isPurchasing) {
      return;
    }

    emit(state.copyWith(status: PaywallStatus.purchasing));

    await _subscriptionService.purchaseSubscription();

    if (isClosed) {
      return;
    }

    emit(state.copyWith(status: PaywallStatus.purchased));
  }
}
