import 'package:flutter/material.dart';

enum AppThemeKeys {
  lightGreen,
  blue,
  dark,
  purple,
  orange,
  mintGlass,
  royalGold,
  coolGrey,
  sunsetRed
}

class ThemeConfig {
  final Color primary;
  final Color bg;
  final Color font;
  final Color panel;
  final Color? card;

  const ThemeConfig({
    required this.primary,
    required this.bg,
    required this.font,
    required this.panel,
    this.card,
  });
}

final Map<AppThemeKeys, ThemeConfig> themeConfigs = {
  AppThemeKeys.lightGreen: ThemeConfig(
    primary: Color(0xFF4CAF50),
    bg: Color(0xFFF8F8F8),
    font: Color(0xFF333333),
    panel: Color(0xFFE6F5E9),
  ),
  AppThemeKeys.blue: ThemeConfig(
    primary: Color(0xFF3498DB),
    bg: Color(0xFFECF0F1),
    font: Color(0xFF2C3E50),
    panel: Color(0xFF2980B9),
  ),
  AppThemeKeys.dark: ThemeConfig(
    primary: Color(0xFFFFA726),
    bg: Color(0xFF2C2C2C),
    font: Color(0xFFF5F5F5),
    panel: Color(0xFF1A1A1A),
    card: Color(0xFF3D3D3D),
  ),
  AppThemeKeys.purple: ThemeConfig(
    primary: Color(0xFF9B59B6),
    bg: Color(0xFFF3E5F5),
    font: Color(0xFF2E004F),
    panel: Color(0xFFDCC6E0),
  ),
  AppThemeKeys.orange: ThemeConfig(
    primary: Color(0xFFFF7043),
    bg: Color(0xFFFFF3E0),
    font: Color(0xFF4E342E),
    panel: Color(0xFFFFCCBC),
  ),
  AppThemeKeys.mintGlass: ThemeConfig(
    primary: Color(0xFF00C4B4),
    bg: Color(0xFFEFFAF9),
    font: Color(0xFF003D39),
    panel: Color(0xCCFFFFFF),
    card: Colors.white70,
  ),
  AppThemeKeys.royalGold: ThemeConfig(
    primary: Color(0xFFD4AF37),
    bg: Color(0xFFFDFCF7),
    font: Color(0xFF3A2F0B),
    panel: Color(0xFFE8D9A8),
  ),
  AppThemeKeys.coolGrey: ThemeConfig(
    primary: Color(0xFF546E7A),
    bg: Color(0xFFF4F6F7),
    font: Color(0xFF263238),
    panel: Color(0xFFE8ECEF),
  ),
  AppThemeKeys.sunsetRed: ThemeConfig(
    primary: Color(0xFFE74C3C),
    bg: Color(0xFFFFF5F4),
    font: Color(0xFF641E16),
    panel: Color(0xFFFFCFC9),
  ),
};

ThemeData generateThemeData(AppThemeKeys key, BuildContext context) {
  final cfg = themeConfigs[key]!;
  final width = MediaQuery.of(context).size.width;
  final scale = width < 700
      ? .9
      : width < 1150
          ? 1.05
          : 1.2;
  final isDark = key == AppThemeKeys.dark;
  final base = isDark
      ? ThemeData.dark(useMaterial3: true)
      : ThemeData.light(useMaterial3: true);

  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: cfg.primary,
      brightness: isDark ? Brightness.dark : Brightness.light,
    ),
    scaffoldBackgroundColor: cfg.bg,
    appBarTheme: AppBarTheme(
      backgroundColor: cfg.panel,
      foregroundColor: cfg.font,
    ),
    textTheme: _textTheme(cfg.font, scale),
    inputDecorationTheme:
        _inputTheme(cfg.font, cfg.primary, Colors.grey, scale, cfg.card),
    elevatedButtonTheme: _btnTheme(cfg.primary, cfg.font, scale),
    cardTheme: _cardTheme(cfg.card),
  );
}

TextTheme _textTheme(Color c, double s) => TextTheme(
      bodyLarge: TextStyle(color: c, fontSize: (13 * s).clamp(11, 22)),
      bodyMedium: TextStyle(color: c, fontSize: (12 * s).clamp(10, 20)),
      bodySmall: TextStyle(color: c, fontSize: (10 * s).clamp(10, 20)),
      titleLarge:
          TextStyle(color: c, fontWeight: FontWeight.bold, fontSize: 18 * s),
      headlineSmall:
          TextStyle(color: c, fontWeight: FontWeight.w600, fontSize: 20 * s),
    );

InputDecorationTheme _inputTheme(
  Color font,
  Color focus,
  Color border,
  double s,
  Color? fill,
) =>
    InputDecorationTheme(
      filled: true,
      fillColor: fill ?? Colors.white,
      contentPadding:
          EdgeInsets.symmetric(vertical: 10 * s, horizontal: 12 * s),
      labelStyle: TextStyle(color: font, fontSize: 12 * s),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      enabledBorder:
          OutlineInputBorder(borderSide: BorderSide(color: border, width: .9)),
      focusedBorder:
          OutlineInputBorder(borderSide: BorderSide(color: focus, width: .9)),
    );

ElevatedButtonThemeData _btnTheme(Color bg, Color fg, double s) =>
    ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        textStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: (14 * s)),
        padding: EdgeInsets.symmetric(horizontal: 14 * s, vertical: 6 * s),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );

CardTheme _cardTheme(Color? c) => CardTheme(
      color: c ?? Colors.white,
      elevation: 2,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

class ThemeProvider with ChangeNotifier {
  AppThemeKeys _themeKey = AppThemeKeys.lightGreen;

  AppThemeKeys get themeKey => _themeKey;

  ThemeData getTheme(BuildContext context) =>
      generateThemeData(_themeKey, context);

  void setTheme(AppThemeKeys key) {
    if (key != _themeKey) {
      _themeKey = key;
      notifyListeners();
    }
  }
}
