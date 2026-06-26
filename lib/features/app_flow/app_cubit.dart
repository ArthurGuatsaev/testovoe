import 'package:bloc/bloc.dart';

import '../../services/onboarding/onboarding_service.dart';
import '../../services/subscription/subscription_service.dart';
import 'app_state.dart';

final class AppCubit extends Cubit<AppState> {
  AppCubit({
    required SubscriptionService subscriptionService,
    required OnboardingService onboardingService,
  }) : _subscriptionService = subscriptionService,
       _onboardingService = onboardingService,
       super(const AppState.loading());

  final SubscriptionService _subscriptionService;
  final OnboardingService _onboardingService;

  Future<void> load() async {
    final hasActiveSubscription = await _subscriptionService
        .hasActiveSubscription();
    final hasSeenOnboarding = await _onboardingService.hasSeenOnboarding();

    if (isClosed) {
      return;
    }

    final step = switch ((hasActiveSubscription, hasSeenOnboarding)) {
      (true, _) => AppStep.home,
      (false, true) => AppStep.paywall,
      (false, false) => AppStep.onboarding,
    };

    emit(
      state.copyWith(step: step, hasActiveSubscription: hasActiveSubscription),
    );
  }

  void showPaywall() {
    emit(state.copyWith(step: AppStep.paywall));
  }

  void showHome({required bool hasActiveSubscription}) {
    emit(
      state.copyWith(
        step: AppStep.home,
        hasActiveSubscription: hasActiveSubscription,
      ),
    );
  }
}
