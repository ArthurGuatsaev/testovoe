import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/onboarding/onboarding_service.dart';
import '../../services/subscription/subscription_service.dart';
import '../home/home_cubit.dart';
import '../home/home_page.dart';
import '../onboarding/onboarding_cubit.dart';
import '../onboarding/onboarding_page.dart';
import '../onboarding/onboarding_state.dart';
import '../paywall/paywall_cubit.dart';
import '../paywall/paywall_page.dart';
import '../paywall/paywall_state.dart';
import 'app_cubit.dart';
import 'app_state.dart';

final class AppFlowView extends StatelessWidget {
  const AppFlowView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        return switch (state.step) {
          AppStep.loading => const _LoadingPage(),
          AppStep.onboarding => const _OnboardingFlow(),
          AppStep.paywall => const _PaywallFlow(),
          AppStep.home => _HomeFlow(
            hasActiveSubscription: state.hasActiveSubscription,
          ),
        };
      },
    );
  }
}

final class _LoadingPage extends StatelessWidget {
  const _LoadingPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}

final class _OnboardingFlow extends StatelessWidget {
  const _OnboardingFlow();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(context.read<OnboardingService>()),
      child: BlocListener<OnboardingCubit, OnboardingState>(
        listenWhen: (previous, current) {
          return previous.status != current.status &&
              current.status == OnboardingStatus.completed;
        },
        listener: (context, state) {
          context.read<AppCubit>().showPaywall();
        },
        child: const OnboardingPage(),
      ),
    );
  }
}

final class _PaywallFlow extends StatelessWidget {
  const _PaywallFlow();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PaywallCubit(context.read<SubscriptionService>()),
      child: BlocListener<PaywallCubit, PaywallState>(
        listenWhen: (previous, current) {
          return previous.status != current.status &&
              (current.status == PaywallStatus.purchased ||
                  current.status == PaywallStatus.closed);
        },
        listener: (context, state) {
          context.read<AppCubit>().showHome(
            hasActiveSubscription: state.status == PaywallStatus.purchased,
          );
        },
        child: const PaywallPage(),
      ),
    );
  }
}

final class _HomeFlow extends StatelessWidget {
  const _HomeFlow({required this.hasActiveSubscription});

  final bool hasActiveSubscription;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(hasActiveSubscription: hasActiveSubscription),
      child: const HomePage(),
    );
  }
}
