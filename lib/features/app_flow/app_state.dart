enum AppStep { loading, onboarding, paywall, home }

final class AppState {
  const AppState({required this.step, this.hasActiveSubscription = false});

  const AppState.loading()
    : step = AppStep.loading,
      hasActiveSubscription = false;

  final AppStep step;
  final bool hasActiveSubscription;

  AppState copyWith({AppStep? step, bool? hasActiveSubscription}) {
    return AppState(
      step: step ?? this.step,
      hasActiveSubscription:
          hasActiveSubscription ?? this.hasActiveSubscription,
    );
  }
}
