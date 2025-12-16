import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const _bg = Color(0xFF0B0B0C);
  static const _surface = Color(0xFF141416);
  static const _surface2 = Color(0xFF1B1B1E);
  static const _outline = Color(0xFF2A2A2E);
  static const _text2 = Color(0xFFB5B5B8);

  static ThemeData dark() {
    final scheme = const ColorScheme.dark(
      surface: _surface,
      onSurface: Colors.white,
      primary: Colors.white,
      onPrimary: Colors.black,
      secondary: Colors.white,
      onSecondary: Colors.black,
      outline: _outline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: _bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: _bg,
        foregroundColor: Colors.white,
        centerTitle: false,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(color: _outline, thickness: 1),
      textTheme: _textTheme(brightness: Brightness.dark),
      cardTheme: const CardThemeData(
        color: _surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surface2,
        hintStyle: const TextStyle(color: _text2),
        labelStyle: const TextStyle(color: _text2),
        prefixIconColor: _text2,
        suffixIconColor: _text2,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white, width: 1.2),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: _surface2,
        selectedColor: Colors.white,
        labelStyle: const TextStyle(color: Colors.white),
        secondaryLabelStyle: const TextStyle(color: Colors.black),
        side: const BorderSide(color: _outline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: _bg,
        indicatorColor: Color(0xFF1B1B1E),
        height: 68,
        labelTextStyle: WidgetStatePropertyAll(TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          textStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          backgroundColor: const WidgetStatePropertyAll(Colors.white),
          foregroundColor: const WidgetStatePropertyAll(Colors.black),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52)),
          side: const WidgetStatePropertyAll(BorderSide(color: _outline)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          foregroundColor: const WidgetStatePropertyAll(Colors.white),
          textStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }

  static ThemeData light() {
    // Optional: keep light simple but aligned.
    final scheme = ColorScheme.fromSeed(seedColor: Colors.grey, brightness: Brightness.light);
    return ThemeData(useMaterial3: true, colorScheme: scheme);
  }

  static TextTheme _textTheme({required Brightness brightness}) {
    const base = TextTheme(
      headlineSmall: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, height: 1.1),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      bodyLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: _text2),
      labelLarge: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
    );
    return base.apply(
      bodyColor: brightness == Brightness.dark ? Colors.white : Colors.black,
      displayColor: brightness == Brightness.dark ? Colors.white : Colors.black,
    );
  }
}
