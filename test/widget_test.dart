import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testovoe_zadanie/data/onboarding/onboarding_repository.dart';
import 'package:testovoe_zadanie/data/subscription/subscription_repository.dart';
import 'package:testovoe_zadanie/main.dart';
import 'package:testovoe_zadanie/services/onboarding/onboarding_service.dart';
import 'package:testovoe_zadanie/services/subscription/subscription_service.dart';

void main() {
  testWidgets('new user completes onboarding and paywall', (tester) async {
    final storage = _FakeAppStorage();

    await _pumpApp(tester, storage);

    expect(find.text('Добро пожаловать'), findsOneWidget);

    await tester.tap(find.text('Продолжить'));
    await tester.pumpAndSettle();

    expect(storage.hasSeenOnboardingValue, isTrue);
    expect(find.text('Откройте полный доступ'), findsOneWidget);
    expect(find.text('Месяц'), findsOneWidget);
    expect(find.text('Год'), findsOneWidget);
    expect(find.text('Скидка'), findsOneWidget);
    expect(find.byTooltip('Close'), findsOneWidget);

    await tester.tap(find.text('Продолжить'));
    await tester.pumpAndSettle();

    expect(storage.hasActiveSubscriptionValue, isTrue);
    expect(find.text('Главный экран'), findsOneWidget);
    expect(find.text('Подписка активна'), findsOneWidget);
  });

  testWidgets('closed paywall opens home without subscription', (tester) async {
    final storage = _FakeAppStorage();

    await _pumpApp(tester, storage);

    await tester.tap(find.text('Продолжить'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(storage.hasActiveSubscriptionValue, isFalse);
    expect(find.text('Главный экран'), findsOneWidget);
    expect(find.text('Подписка не оформлена'), findsOneWidget);
  });

  testWidgets('seen onboarding without subscription starts from paywall', (
    tester,
  ) async {
    final storage = _FakeAppStorage(hasSeenOnboardingValue: true);

    await _pumpApp(tester, storage);

    expect(find.text('Откройте полный доступ'), findsOneWidget);
    expect(find.text('Добро пожаловать'), findsNothing);
    expect(find.text('Главный экран'), findsNothing);
  });

  testWidgets('onboarding is not shown after first completion', (tester) async {
    final storage = _FakeAppStorage();

    await _pumpApp(tester, storage);

    await tester.tap(find.text('Продолжить'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    await _pumpApp(tester, storage);

    expect(find.text('Откройте полный доступ'), findsOneWidget);
    expect(find.text('Добро пожаловать'), findsNothing);
  });

  testWidgets('active subscription opens home immediately', (tester) async {
    final storage = _FakeAppStorage(hasActiveSubscriptionValue: true);

    await _pumpApp(tester, storage);

    expect(find.text('Главный экран'), findsOneWidget);
    expect(find.text('Подписка активна'), findsOneWidget);
    expect(find.text('Добро пожаловать'), findsNothing);
    expect(find.text('Откройте полный доступ'), findsNothing);
  });
}

Future<void> _pumpApp(WidgetTester tester, _FakeAppStorage storage) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  await tester.pumpWidget(
    MyApp(
      onboardingService: OnboardingService(storage),
      subscriptionService: SubscriptionService(storage),
    ),
  );
  await tester.pumpAndSettle();
}

final class _FakeAppStorage
    implements OnboardingRepository, SubscriptionRepository {
  _FakeAppStorage({
    this.hasSeenOnboardingValue = false,
    this.hasActiveSubscriptionValue = false,
  });

  bool hasSeenOnboardingValue;
  bool hasActiveSubscriptionValue;

  @override
  Future<bool> hasSeenOnboarding() async {
    return hasSeenOnboardingValue;
  }

  @override
  Future<void> saveOnboardingSeen() async {
    hasSeenOnboardingValue = true;
  }

  @override
  Future<bool> hasActiveSubscription() async {
    return hasActiveSubscriptionValue;
  }

  @override
  Future<void> saveActiveSubscription() async {
    hasActiveSubscriptionValue = true;
  }
}
