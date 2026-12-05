import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'theme_preference.dart';

part 'app_theme_mode.g.dart';

@Riverpod(keepAlive: true)
class AppThemeMode extends _$AppThemeMode {
  static const _key = 'app.themeMode';
  Object? _generation;

  @override
  Future<ThemePreference> build() async {
    _generation = Object();
    ref.onDispose(() => _generation = null);
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_key);
    return ThemePreference(
      mode: ThemeMode.values.firstWhere(
        (mode) => mode.name == saved,
        orElse: () => ThemeMode.system,
      ),
    );
  }

  Future<bool> select(ThemeMode mode) async {
    final previous = state.value;
    if (state.isLoading || previous == null || previous.isSaving) return false;
    if (previous.mode == mode) return true;
    final generation = _generation;
    state = AsyncData(previous.copyWith(isSaving: true));
    final result = await AsyncValue.guard(() async {
      final preferences = await SharedPreferences.getInstance();
      if (!await preferences.setString(_key, mode.name)) {
        throw StateError('Theme preference could not be saved');
      }
      return ThemePreference(mode: mode);
    });
    if (_generation == generation && ref.mounted) {
      state = result.hasError ? AsyncData(previous) : result;
    }
    return !result.hasError;
  }
}
