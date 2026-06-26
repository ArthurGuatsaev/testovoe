import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/onboarding/onboarding_repository_impl.dart';
import 'data/subscription/subscription_repository_impl.dart';
import 'features/app_flow/app_cubit.dart';
import 'features/app_flow/app_flow_view.dart';
import 'services/onboarding/onboarding_service.dart';
import 'services/subscription/subscription_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = SharedPreferencesAsync();
  final onboardingRepository = SharedPreferencesOnboardingRepository(
    preferences,
  );
  final subscriptionRepository = SharedPreferencesSubscriptionRepository(
    preferences,
  );
  final onboardingService = OnboardingService(onboardingRepository);
  final subscriptionService = SubscriptionService(subscriptionRepository);

  runApp(
    MyApp(
      onboardingService: onboardingService,
      subscriptionService: subscriptionService,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    required this.onboardingService,
    required this.subscriptionService,
    super.key,
  });

  final OnboardingService onboardingService;
  final SubscriptionService subscriptionService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Subscription Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: Color(0xFFF8FAFC),
        ),
      ),
      home: MultiRepositoryProvider(
        providers: [
          RepositoryProvider.value(value: onboardingService),
          RepositoryProvider.value(value: subscriptionService),
        ],
        child: BlocProvider(
          create: (_) => AppCubit(
            onboardingService: onboardingService,
            subscriptionService: subscriptionService,
          )..load(),
          child: const AppFlowView(),
        ),
      ),
    );
  }
}
