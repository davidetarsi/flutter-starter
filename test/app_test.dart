import 'package:easy_localization/easy_localization.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter/app/app.dart';
import 'package:flutter_starter/features/example/application/example_providers.dart';
import 'package:flutter_starter/features/example/domain/example_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/controlled_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('renders offline example without a service connection', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: StarterApp(locale: Locale('it'))),
    );
    await tester.pumpAndSettle();
    expect(find.text('Flutter'), findsOneWidget);
    expect(find.text('Riverpod'), findsOneWidget);
    expect(find.text('Material 3'), findsOneWidget);
  });

  testWidgets('shows loading then localized English empty state', (
    tester,
  ) async {
    final repository = ControlledRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [exampleRepositoryProvider.overrideWithValue(repository)],
        child: const StarterApp(locale: Locale('en')),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    repository.pending.complete(const []);
    await tester.pumpAndSettle();
    expect(find.text('No items yet'), findsOneWidget);
    expect(find.text('Reload'), findsOneWidget);
  });

  testWidgets('hides technical errors and retries into recovered content', (
    tester,
  ) async {
    final repository = ControlledRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [exampleRepositoryProvider.overrideWithValue(repository)],
        child: const StarterApp(locale: Locale('it')),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    repository.pending.completeError(StateError('secret-token'));
    await tester.pumpAndSettle();
    expect(find.textContaining('secret-token'), findsNothing);
    expect(find.text('Riprova'), findsOneWidget);
    repository.pending = Completer<List<ExampleItem>>();
    await tester.tap(find.text('Riprova'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    repository.pending.complete(const [
      ExampleItem(id: 'ok', label: 'Recovered'),
    ]);
    await tester.pumpAndSettle();
    expect(find.text('Recovered'), findsOneWidget);
  });

  testWidgets('settings route switches language and restores the theme', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'locale': 'it'});
    await tester.runAsync(EasyLocalization.ensureInitialized);
    await tester.pumpWidget(const ProviderScope(child: StarterApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Impostazioni'));
    await tester.pumpAndSettle();
    expect(find.text('Aspetto'), findsOneWidget);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.system,
    );
    await tester.tap(find.text('Scuro'));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('Aspetto'))).brightness,
      Brightness.dark,
    );
    await tester.tap(find.text('Inglese'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);

    expect((await SharedPreferences.getInstance()).getString('locale'), 'en');
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.runAsync(EasyLocalization.ensureInitialized);
    await tester.pumpWidget(const ProviderScope(child: StarterApp()));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('System'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.system,
    );
  });

  testWidgets('remains usable with large text on a narrow display', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      const ProviderScope(child: StarterApp(locale: Locale('it'))),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    // ListView builds lazily: scroll to content pushed off-screen by large text.
    await tester.scrollUntilVisible(find.text('Flutter').hitTestable(), 200);
    final reload = find.text('Ricarica').hitTestable();
    await tester.scrollUntilVisible(reload, 200);
    await tester.tap(reload);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
