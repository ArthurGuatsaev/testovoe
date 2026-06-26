import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'models/subscription_plan.dart';
import 'paywall_cubit.dart';
import 'paywall_state.dart';
import 'widgets/subscription_option_card.dart';

final class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return BlocBuilder<PaywallCubit, PaywallState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final minHeight = math.max(0.0, constraints.maxHeight - 48);

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: minHeight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: CloseButton(
                                onPressed: state.isPurchasing
                                    ? null
                                    : context.read<PaywallCubit>().closePaywall,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Icon(
                              Icons.workspace_premium_rounded,
                              size: 52,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'Откройте полный доступ',
                              textAlign: TextAlign.center,
                              style: textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Выберите подписку, чтобы перейти к главному экрану.',
                              textAlign: TextAlign.center,
                              style: textTheme.bodyLarge?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 28),
                            SubscriptionOptionCard(
                              title: 'Месяц',
                              price: '399 ₽',
                              description: 'Гибкий доступ на 30 дней',
                              isSelected:
                                  state.selectedPlan ==
                                  SubscriptionPlan.monthly,
                              onTap: () => context
                                  .read<PaywallCubit>()
                                  .selectPlan(SubscriptionPlan.monthly),
                            ),
                            const SizedBox(height: 12),
                            SubscriptionOptionCard(
                              title: 'Год',
                              price: '2 990 ₽',
                              description: 'Выгоднее помесячной оплаты',
                              badge: 'Скидка',
                              isSelected:
                                  state.selectedPlan == SubscriptionPlan.yearly,
                              onTap: () => context
                                  .read<PaywallCubit>()
                                  .selectPlan(SubscriptionPlan.yearly),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 32),
                          child: FilledButton.icon(
                            onPressed: state.isPurchasing
                                ? null
                                : context
                                      .read<PaywallCubit>()
                                      .purchaseSubscription,
                            icon: state.isPurchasing
                                ? const SizedBox.square(
                                    dimension: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.lock_open_rounded),
                            label: Text(
                              state.isPurchasing ? 'Покупаем...' : 'Продолжить',
                            ),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(54),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
