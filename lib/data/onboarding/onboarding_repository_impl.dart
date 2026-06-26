import 'package:shared_preferences/shared_preferences.dart';

import 'onboarding_repository.dart';

const _hasSeenOnboardingKey = 'has_seen_onboarding';

final class SharedPreferencesOnboardingRepository
    implements OnboardingRepository {
  const SharedPreferencesOnboardingRepository(this._preferences);

  final SharedPreferencesAsync _preferences;

  @override
  Future<bool> hasSeenOnboarding() async {
    return await _preferences.getBool(_hasSeenOnboardingKey) ?? false;
  }

  @override
  Future<void> saveOnboardingSeen() {
    return _preferences.setBool(_hasSeenOnboardingKey, true);
  }
}
