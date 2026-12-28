import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettingsState {
  const AppSettingsState({
    this.locale = const Locale('en'),
    this.themeMode = ThemeMode.system,
    this.highContrast = false,
    this.fontScale = 1.0,
    this.onboardingCompleted = false,
    this.isGuest = true,
  });

  final Locale locale;
  final ThemeMode themeMode;
  final bool highContrast;
  final double fontScale;
  final bool onboardingCompleted;
  final bool isGuest;

  AppSettingsState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
    bool? highContrast,
    double? fontScale,
    bool? onboardingCompleted,
    bool? isGuest,
  }) {
    return AppSettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      highContrast: highContrast ?? this.highContrast,
      fontScale: fontScale ?? this.fontScale,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      isGuest: isGuest ?? this.isGuest,
    );
  }
}

class AppSettingsNotifier extends StateNotifier<AppSettingsState> {
  AppSettingsNotifier() : super(const AppSettingsState()) {
    _load();
  }

  static const _kLang = 'plainora_lang';
  static const _kTheme = 'plainora_theme';
  static const _kContrast = 'plainora_contrast';
  static const _kFontScale = 'plainora_font_scale';
  static const _kOnboarded = 'plainora_onboarded';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final lang = prefs.getString(_kLang) ?? 'en';
    final themeIdx = prefs.getInt(_kTheme) ?? ThemeMode.system.index;
    final contrast = prefs.getBool(_kContrast) ?? false;
    final scale = prefs.getDouble(_kFontScale) ?? 1.0;
    final onboarded = prefs.getBool(_kOnboarded) ?? false;

    state = state.copyWith(
      locale: Locale(lang),
      themeMode: ThemeMode.values[themeIdx.clamp(0, 2)],
      highContrast: contrast,
      fontScale: scale,
      onboardingCompleted: onboarded,
    );
  }

  Future<void> setLocale(Locale locale) async {
    state = state.copyWith(locale: locale);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kLang, locale.languageCode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kTheme, mode.index);
  }

  Future<void> setHighContrast(bool value) async {
    state = state.copyWith(highContrast: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kContrast, value);
  }

  Future<void> setFontScale(double value) async {
    state = state.copyWith(fontScale: value.clamp(0.85, 1.5));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_kFontScale, state.fontScale);
  }

  Future<void> completeOnboarding({bool asGuest = true}) async {
    state = state.copyWith(onboardingCompleted: true, isGuest: asGuest);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kOnboarded, true);
  }
}

final appSettingsProvider =
    StateNotifierProvider<AppSettingsNotifier, AppSettingsState>(
  (ref) => AppSettingsNotifier(),
);
