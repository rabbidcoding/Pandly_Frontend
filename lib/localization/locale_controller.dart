import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LocaleController extends StateNotifier<Locale?> {
  LocaleController() : super(null);

  Locale? get currentLocale => state;

  void setLocale(Locale locale) {
    if (state == locale) return;
    state = locale;
  }

  void useSystemLocale() {
    state = null;
  }
}

final localeProvider = StateNotifierProvider<LocaleController, Locale?>((ref) {
  return LocaleController();
});
