import 'package:flutter/material.dart';

class AppTheme {
  static const Color emerald950 = Color(0xFF032216);
  static const Color emerald900 = Color(0xFF064730);
  static const Color emerald700 = Color(0xFF0C6B48);
  static const Color emerald600 = Color(0xFF0F8558);
  static const Color emerald100 = Color(0x3810B981);

  static const Color gold500 = Color(0xFFB98018);
  static const Color gold200 = Color(0xFFFFFFFF);

  static const Color bg = Color(0xFF04291C);
  static const Color card = Color(0xFF094530);
  static const Color textDark = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFFD8EFE3);
  static const Color border = Color(0x38A7F3D0);
  static const Color danger = Color(0xFFFCA5A5);

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [emerald950, Color(0xFF074C33), Color(0xFF0D704C)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFB98018), Color(0xFF9A660B)],
  );

  static ThemeData buildTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'Tajawal',
      scaffoldBackgroundColor: bg,
      canvasColor: card,
      dialogBackgroundColor: card,
      colorScheme: const ColorScheme.dark(
        primary: emerald600,
        secondary: gold500,
        surface: card,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Colors.white,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white),
        bodySmall: TextStyle(color: textMuted),
        titleLarge: TextStyle(color: Colors.white, fontFamily: 'Cairo'),
        titleMedium: TextStyle(color: Colors.white, fontFamily: 'Cairo'),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      cardTheme: CardTheme(
        color: card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF053222),
        labelStyle: const TextStyle(color: Colors.white),
        hintStyle: const TextStyle(color: Color(0x8CFFFFFF)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0x47A7F3D0), width: 1.4),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0x47A7F3D0), width: 1.4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFF4C452), width: 1.8),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: emerald600,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
