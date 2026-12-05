import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'theme_preference.freezed.dart';

@freezed
abstract class ThemePreference with _$ThemePreference {
  const factory ThemePreference({
    required ThemeMode mode,
    @Default(false) bool isSaving,
  }) = _ThemePreference;
}
