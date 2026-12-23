// ============================================================
// 📄 FILE: Quản lý ngôn ngữ VI/EN (lưu lựa chọn người dùng)
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Quản lý ngôn ngữ hiển thị của app (Tiếng Việt / English).
/// Thiết kế giống [themeProvider]: lưu lựa chọn bằng SharedPreferences để
/// giữ nguyên sau khi mở lại app. Mặc định Tiếng Việt.
final localeProvider =
    StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

/// Danh sách ngôn ngữ được hỗ trợ (dùng chung cho MaterialApp).
const List<Locale> kSupportedLocales = [
  Locale('vi'),
  Locale('en'),
];

class LocaleNotifier extends StateNotifier<Locale> {
  static const _localeKey = 'app_locale';

  LocaleNotifier() : super(const Locale('vi')) {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_localeKey);
      if (code == 'en' || code == 'vi') {
        state = Locale(code!);
      }
    } catch (_) {}
  }

  bool get isEnglish => state.languageCode == 'en';

  /// Đổi sang một ngôn ngữ cụ thể.
  Future<void> setLocale(Locale locale) async {
    if (locale.languageCode != 'en' && locale.languageCode != 'vi') return;
    state = locale;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localeKey, locale.languageCode);
    } catch (_) {}
  }

  /// Chuyển qua lại giữa Việt và Anh (dùng cho nút toggle nhanh).
  Future<void> toggleLocale() async {
    final next = isEnglish ? const Locale('vi') : const Locale('en');
    await setLocale(next);
  }
}
