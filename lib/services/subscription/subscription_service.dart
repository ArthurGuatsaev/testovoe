import '../../data/subscription/subscription_repository.dart';

final class SubscriptionService {
  const SubscriptionService(this._subscriptionRepository);

  final SubscriptionRepository _subscriptionRepository;

  Future<bool> hasActiveSubscription() {
    return _subscriptionRepository.hasActiveSubscription();
  }

  Future<void> purchaseSubscription() {
    return _subscriptionRepository.saveActiveSubscription();
  }
}
