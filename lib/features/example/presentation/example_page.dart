import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../../ui/theme/app_motion.dart';
import '../../../ui/theme/app_spacing.dart';
import '../../../ui/widgets/app_button.dart';
import '../../../ui/widgets/app_message.dart';
import '../application/example_providers.dart';

class ExamplePage extends ConsumerWidget {
  const ExamplePage({super.key, required this.appName});

  final String appName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final result = ref.watch(exampleControllerProvider);
    void reload() => ref.read(exampleControllerProvider.notifier).reload();

    return Scaffold(
      appBar: AppBar(title: Text(appName)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.contentMaxWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.large),
              children: [
                Text(
                  l10n.welcomeTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.small),
                Text(l10n.welcomeBody),
                const SizedBox(height: AppSpacing.large),
                AnimatedSwitcher(
                  duration: AppMotion.standard(context),
                  child: result.when(
                    skipLoadingOnRefresh: false,
                    loading: () => Padding(
                      key: const ValueKey('loading'),
                      padding: const EdgeInsets.all(AppSpacing.large),
                      child: Center(
                        child: CircularProgressIndicator(
                          semanticsLabel: l10n.loading,
                        ),
                      ),
                    ),
                    error: (_, _) => AppMessage(
                      key: const ValueKey('error'),
                      title: l10n.errorTitle,
                      message: l10n.errorBody,
                      actionLabel: l10n.retry,
                      onAction: reload,
                    ),
                    data: (items) => items.isEmpty
                        ? AppMessage(
                            key: const ValueKey('empty'),
                            title: l10n.emptyTitle,
                            message: l10n.emptyBody,
                            actionLabel: l10n.reload,
                            onAction: reload,
                          )
                        : Column(
                            key: const ValueKey('data'),
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (final item in items)
                                Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                      AppSpacing.medium,
                                    ),
                                    child: Text(
                                      item.label,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: AppSpacing.medium),
                              AppButton(label: l10n.reload, onPressed: reload),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
