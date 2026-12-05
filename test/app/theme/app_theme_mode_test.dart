import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter/app/theme/app_theme_mode.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'keeps the previous theme while saving and ignores overlapping writes',
    () async {
      SharedPreferences.setMockInitialValues({'app.themeMode': 'dark'});
      final container = ProviderContainer.test();
      final previous = await container.read(appThemeModeProvider.future);
      expect(previous.mode, ThemeMode.dark);

      final notifier = container.read(appThemeModeProvider.notifier);
      final saving = notifier.select(ThemeMode.light);
      final pending = container.read(appThemeModeProvider).requireValue;
      expect(pending.mode, ThemeMode.dark);
      expect(pending.isSaving, isTrue);
      expect(await notifier.select(ThemeMode.system), isFalse);

      expect(await saving, isTrue);
      final saved = container.read(appThemeModeProvider).requireValue;
      expect(saved.mode, ThemeMode.light);
      expect(saved.isSaving, isFalse);
      expect(
        (await SharedPreferences.getInstance()).getString('app.themeMode'),
        'light',
      );
    },
  );

  test(
    'finishing a save after disposal does not update disposed state',
    () async {
      SharedPreferences.setMockInitialValues({'app.themeMode': 'dark'});
      final container = ProviderContainer();
      await container.read(appThemeModeProvider.future);

      final saving = container
          .read(appThemeModeProvider.notifier)
          .select(ThemeMode.light);
      container.dispose();

      expect(await saving, isTrue);
    },
  );
}
