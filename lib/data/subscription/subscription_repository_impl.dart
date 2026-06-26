import 'package:shared_preferences/shared_preferences.dart';

import 'subscription_repository.dart';

const _hasActiveSubscriptionKey = 'has_active_subscription';

final class SharedPreferencesSubscriptionRepository
    implements SubscriptionRepository {
  const SharedPreferencesSubscriptionRepository(this._preferences);

  final SharedPreferencesAsync _preferences;

  @override
  Future<bool> hasActiveSubscription() async {
    return await _preferences.getBool(_hasActiveSubscriptionKey) ?? false;
  }

  @override
  Future<void> saveActiveSubscription() {
    return _preferences.setBool(_hasActiveSubscriptionKey, true);
  }
}
