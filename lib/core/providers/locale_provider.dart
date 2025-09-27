import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class LocaleProvider with ChangeNotifier {
  Locale _locale = const Locale('en', '');

  Locale get locale => _locale;

  Future<void> loadLocale() async {
    final languageCode = await StorageService.getString('language_code') ?? 'en';
    _locale = Locale(languageCode, '');
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;

    _locale = locale;
    await StorageService.saveString('language_code', locale.languageCode);
    notifyListeners();
  }

  bool get isEnglish => _locale.languageCode == 'en';
  bool get isTamil => _locale.languageCode == 'ta';
}