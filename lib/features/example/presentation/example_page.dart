import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/locale_keys.g.dart';
import '../../../ui/theme/app_motion.dart';
import '../../../ui/theme/app_spacing.dart';
import '../../../ui/widgets/app_button.dart';
import '../../../ui/widgets/app_message.dart';
import '../../../ui/widgets/app_loading.dart';
import '../application/example_providers.dart';

class ExamplePage extends ConsumerWidget {
  const ExamplePage({
    super.key,
    required this.appName,
    required this.settingsAction,
  });

  final String appName;
  final Widget settingsAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(exampleControllerProvider);
    void reload() => ref.read(exampleControllerProvider.notifier).reload();

    return Scaffold(
      appBar: AppBar(title: Text(appName), actions: [settingsAction]),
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
                  LocaleKeys.welcomeTitle.tr(context: context),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.small),
                Text(LocaleKeys.welcomeBody.tr(context: context)),
                const SizedBox(height: AppSpacing.large),
                AnimatedSwitcher(
                  duration: AppMotion.standard(context),
                  child: result.when(
                    skipLoadingOnRefresh: false,
                    loading: () => AppLoading(
                      key: const ValueKey('loading'),
                      label: LocaleKeys.loading.tr(context: context),
                    ),
                    error: (_, _) => AppMessage(
                      key: const ValueKey('error'),
                      title: LocaleKeys.errorTitle.tr(context: context),
                      message: LocaleKeys.errorBody.tr(context: context),
                      actionLabel: LocaleKeys.retry.tr(context: context),
                      onAction: reload,
                    ),
                    data: (items) => items.isEmpty
                        ? AppMessage(
                            key: const ValueKey('empty'),
                            title: LocaleKeys.emptyTitle.tr(context: context),
                            message: LocaleKeys.emptyBody.tr(context: context),
                            actionLabel: LocaleKeys.reload.tr(context: context),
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
                              AppButton(
                                label: LocaleKeys.reload.tr(context: context),
                                onPressed: reload,
                              ),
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
