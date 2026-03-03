import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/i18n/l10n.dart';

class LanguageController extends StateNotifier<Locale> {
  static const _key = "app_language_code";

  LanguageController() : super(const Locale('en')) {
    _load();
  }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    final code = sp.getString(_key) ?? 'en';
    state = Locale(code);
  }

  Future<void> setLang(AppLang lang) async {
    final locale = L10n.localeFromLang(lang);
    state = locale;
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_key, locale.languageCode);
  }
}