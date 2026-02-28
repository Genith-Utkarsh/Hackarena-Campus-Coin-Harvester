import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // ─── Brand Colors ────────────────────────────────────────
  static const Color primary = Color(0xFF22C55E);
  static const Color primaryDark = Color(0xFF16A34A);
  static const Color primaryBg = Color(0xFF0B3D1E);

  // ─── Semantic ────────────────────────────────────────────
  static const Color error = Color(0xFFF85149);
  static const Color warning = Color(0xFFF0883E);
  static const Color info = Color(0xFF58A6FF);

  // ─── Dark Palette ────────────────────────────────────────
  static const Color bgDark = Color(0xFF0D1117);
  static const Color cardDark = Color(0xFF151B23);
  static const Color borderDark = Color(0xFF21262D);
  static const Color surfaceDark = Color(0xFF1C2333);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGray = Color(0xFF7D8590);
  static const Color textMuted = Color(0xFF484F58);

  // ─── Radius ──────────────────────────────────────────────
  static final BorderRadius cardRadius = BorderRadius.circular(16);
  static final BorderRadius btnRadius = BorderRadius.circular(14);

  // ─── DARK THEME ──────────────────────────────────────────
  static ThemeData get darkTheme {
    final base = GoogleFonts.interTextTheme(ThemeData.dark().textTheme);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primary, secondary: primaryDark,
        surface: cardDark, onSurface: textWhite,
        surfaceContainerHighest: surfaceDark, outline: borderDark,
      ),
      scaffoldBackgroundColor: bgDark,
      textTheme: _text(base, Brightness.dark),
      cardTheme: CardThemeData(
        color: cardDark, elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: cardRadius, side: const BorderSide(color: borderDark)),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      ),
      elevatedButtonTheme: _btn(),
      outlinedButtonTheme: _outBtn(borderDark),
      inputDecorationTheme: _input(cardDark, borderDark, textMuted),
      appBarTheme: AppBarTheme(
        backgroundColor: bgDark, foregroundColor: textWhite,
        elevation: 0, scrolledUnderElevation: 0, centerTitle: false,
        titleTextStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: textWhite),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: bgDark, selectedItemColor: primary,
        unselectedItemColor: textMuted, type: BottomNavigationBarType.fixed, elevation: 0,
      ),
      dividerColor: borderDark,
    );
  }

  // ─── LIGHT THEME ─────────────────────────────────────────
  static ThemeData get lightTheme {
    final base = GoogleFonts.interTextTheme(ThemeData.light().textTheme);
    const bg = Color(0xFFF6F8FA);
    const border = Color(0xFFD0D7DE);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: primary, secondary: primaryDark,
        surface: Colors.white, onSurface: Color(0xFF0D1117),
        surfaceContainerHighest: bg, outline: border,
      ),
      scaffoldBackgroundColor: bg,
      textTheme: _text(base, Brightness.light),
      cardTheme: CardThemeData(
        color: Colors.white, elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: cardRadius, side: const BorderSide(color: border)),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      ),
      elevatedButtonTheme: _btn(),
      outlinedButtonTheme: _outBtn(border),
      inputDecorationTheme: _input(Colors.white, border, const Color(0xFF6E7781)),
      appBarTheme: AppBarTheme(
        backgroundColor: bg, foregroundColor: const Color(0xFF0D1117),
        elevation: 0, scrolledUnderElevation: 0, centerTitle: false,
        titleTextStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF0D1117)),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white, selectedItemColor: primary,
        unselectedItemColor: Color(0xFF6E7781), type: BottomNavigationBarType.fixed, elevation: 0,
      ),
      dividerColor: border,
    );
  }

  static TextTheme _text(TextTheme b, Brightness br) {
    final c = br == Brightness.dark ? textWhite : const Color(0xFF0D1117);
    final s = br == Brightness.dark ? textGray : const Color(0xFF57606A);
    return b.copyWith(
      displayLarge: b.displayLarge?.copyWith(fontSize: 48, fontWeight: FontWeight.w700, color: c),
      displayMedium: b.displayMedium?.copyWith(fontSize: 34, fontWeight: FontWeight.w700, color: c),
      headlineMedium: b.headlineMedium?.copyWith(fontSize: 24, fontWeight: FontWeight.w700, color: c),
      titleLarge: b.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w600, color: c),
      titleMedium: b.titleMedium?.copyWith(fontSize: 16, fontWeight: FontWeight.w500, color: c),
      bodyLarge: b.bodyLarge?.copyWith(fontSize: 16, color: c),
      bodyMedium: b.bodyMedium?.copyWith(fontSize: 14, color: s),
      labelLarge: b.labelLarge?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
    );
  }

  static ElevatedButtonThemeData _btn() => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primary, foregroundColor: Colors.white, elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: btnRadius),
      textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15),
    ),
  );

  static OutlinedButtonThemeData _outBtn(Color border) => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: primary,
      side: BorderSide(color: border, width: 1.5),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: btnRadius),
    ),
  );

  static InputDecorationTheme _input(Color fill, Color border, Color hint) => InputDecorationTheme(
    filled: true, fillColor: fill,
    border: OutlineInputBorder(borderRadius: btnRadius, borderSide: BorderSide(color: border)),
    enabledBorder: OutlineInputBorder(borderRadius: btnRadius, borderSide: BorderSide(color: border)),
    focusedBorder: OutlineInputBorder(borderRadius: btnRadius, borderSide: const BorderSide(color: primary, width: 2)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    hintStyle: GoogleFonts.inter(color: hint, fontSize: 15),
  );
}

extension ThemeColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Color get cardColor => isDark ? AppTheme.cardDark : Colors.white;
  Color get borderColor => isDark ? AppTheme.borderDark : const Color(0xFFD0D7DE);
  Color get textPrimary => isDark ? AppTheme.textWhite : const Color(0xFF0D1117);
  Color get textSecondary => isDark ? AppTheme.textGray : const Color(0xFF57606A);
  Color get textHint => isDark ? AppTheme.textMuted : const Color(0xFF8C959F);
}
