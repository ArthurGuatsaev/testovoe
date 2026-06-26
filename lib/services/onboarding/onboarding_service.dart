import '../../data/onboarding/onboarding_repository.dart';

final class OnboardingService {
  const OnboardingService(this._onboardingRepository);

  final OnboardingRepository _onboardingRepository;

  Future<bool> hasSeenOnboarding() {
    return _onboardingRepository.hasSeenOnboarding();
  }

  Future<void> markOnboardingSeen() {
    return _onboardingRepository.saveOnboardingSeen();
  }
}
