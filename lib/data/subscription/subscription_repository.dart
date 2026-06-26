abstract interface class SubscriptionRepository {
  Future<bool> hasActiveSubscription();

  Future<void> saveActiveSubscription();
}
