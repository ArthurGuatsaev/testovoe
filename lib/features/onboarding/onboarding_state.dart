enum OnboardingStatus { initial, saving, completed }

final class OnboardingState {
  const OnboardingState({this.status = OnboardingStatus.initial});

  final OnboardingStatus status;

  bool get isSaving => status == OnboardingStatus.saving;
}
