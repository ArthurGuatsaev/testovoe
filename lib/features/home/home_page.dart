import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_cubit.dart';
import 'home_state.dart';

final class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final subscriptionTitle = state.hasActiveSubscription
            ? 'Подписка активна'
            : 'Подписка не оформлена';
        final subscriptionDescription = state.hasActiveSubscription
            ? 'Теперь основной контент доступен сразу после запуска.'
            : 'Вы закрыли экран подписки. При следующем запуске снова откроется экран подписки.';
        final subscriptionIcon = state.hasActiveSubscription
            ? Icons.verified_rounded
            : Icons.info_rounded;

        return Scaffold(
          appBar: AppBar(title: const Text('Главный экран')),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          subscriptionIcon,
                          color: colorScheme.onPrimaryContainer,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          subscriptionTitle,
                          style: textTheme.titleLarge?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subscriptionDescription,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const _HomeListItem(
                  icon: Icons.article_rounded,
                  title: 'Материалы дня',
                  subtitle: 'Короткая подборка полезного контента.',
                ),
                const _HomeListItem(
                  icon: Icons.bookmark_rounded,
                  title: 'Избранное',
                  subtitle: 'Сохраненные элементы всегда под рукой.',
                ),
                const _HomeListItem(
                  icon: Icons.trending_up_rounded,
                  title: 'Прогресс',
                  subtitle: 'Несколько заметок о последних действиях.',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

final class _HomeListItem extends StatelessWidget {
  const _HomeListItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          border: Border.all(color: colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ListTile(
          leading: Icon(icon, color: colorScheme.primary),
          title: Text(title),
          subtitle: Text(subtitle),
        ),
      ),
    );
  }
}
