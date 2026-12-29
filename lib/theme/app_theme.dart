import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color emerald = Color(0xFF1B5E4B);
  static const Color emeraldLight = Color(0xFF2E7D64);
  static const Color gold = Color(0xFFB88A44);
  static const Color warmCream = Color(0xFFF7F4EE);
  static const Color warmSurface = Color(0xFFFFFFFF);
  static const Color darkBg = Color(0xFF101715);
  static const Color darkSurface = Color(0xFF192420);

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: emerald,
      brightness: Brightness.light,
      surface: warmSurface,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: warmCream,
      appBarTheme: const AppBarTheme(
        backgroundColor: warmCream,
        foregroundColor: Color(0xFF142822),
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: warmSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: emerald.withValues(alpha: 0.08)),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: emeraldLight,
      brightness: Brightness.dark,
      surface: darkSurface,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: darkBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBg,
        foregroundColor: Color(0xFFEAF2EE),
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
      ),
    );
  }
}
