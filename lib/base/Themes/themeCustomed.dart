import 'package:material_ui/material_ui.dart';

import '../Consts/colors.dart';

/// Typographie officielle : Manrope (graisses 400 à 800).
/// Chargée depuis assets/fonts/Manrope-Variable.ttf, sinon police système.
class TTextTheme {
  TTextTheme._();

  static const String _font = "Manrope";

  /// ─── Mode clair ──────────────────────────────────────────────────────────
  static TextTheme lightTextTheme = TextTheme(
    headlineLarge: TextStyle(fontFamily: _font, fontSize: 32, fontWeight: FontWeight.w800, color: textColor, height: 1.2),
    headlineMedium: TextStyle(fontFamily: _font, fontSize: 24, fontWeight: FontWeight.w800, color: textColor, height: 1.25),
    headlineSmall: TextStyle(fontFamily: _font, fontSize: 18, fontWeight: FontWeight.w700, color: textColor, height: 1.3),

    titleLarge: TextStyle(fontFamily: _font, fontSize: 17, fontWeight: FontWeight.w700, color: textColor),
    titleMedium: TextStyle(fontFamily: _font, fontSize: 15, fontWeight: FontWeight.w600, color: textColor),
    titleSmall: TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w500, color: subTextColor),

    bodyLarge: TextStyle(fontFamily: _font, fontSize: 16, fontWeight: FontWeight.w500, color: textColor, height: 1.5),
    bodyMedium: TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w400, color: textColor, height: 1.5),
    bodySmall: TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w400, color: subTextColor, height: 1.4),

    labelLarge: TextStyle(fontFamily: _font, fontSize: 15, fontWeight: FontWeight.w700, color: whiteColor, letterSpacing: 0.2),
    labelMedium: TextStyle(fontFamily: _font, fontSize: 13, fontWeight: FontWeight.w600, color: textColor),
    labelSmall: TextStyle(fontFamily: _font, fontSize: 11, fontWeight: FontWeight.w600, color: hintColor, letterSpacing: 0.2),
  );

  /// ─── Mode sombre (automatique selon le réglage du téléphone) ─────────────
  static TextTheme darkTextTheme = TextTheme(
    headlineLarge: TextStyle(fontFamily: _font, fontSize: 32, fontWeight: FontWeight.w800, color: whiteColor, height: 1.2),
    headlineMedium: TextStyle(fontFamily: _font, fontSize: 24, fontWeight: FontWeight.w800, color: whiteColor, height: 1.25),
    headlineSmall: TextStyle(fontFamily: _font, fontSize: 18, fontWeight: FontWeight.w700, color: whiteColor, height: 1.3),

    titleLarge: TextStyle(fontFamily: _font, fontSize: 17, fontWeight: FontWeight.w700, color: whiteColor),
    titleMedium: TextStyle(fontFamily: _font, fontSize: 15, fontWeight: FontWeight.w600, color: whiteColor),
    titleSmall: TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w500, color: hintColor),

    bodyLarge: TextStyle(fontFamily: _font, fontSize: 16, fontWeight: FontWeight.w500, color: whiteColor, height: 1.5),
    bodyMedium: TextStyle(fontFamily: _font, fontSize: 14, fontWeight: FontWeight.w400, color: whiteColor, height: 1.5),
    bodySmall: TextStyle(fontFamily: _font, fontSize: 12, fontWeight: FontWeight.w400, color: hintColor, height: 1.4),

    labelLarge: TextStyle(fontFamily: _font, fontSize: 15, fontWeight: FontWeight.w700, color: whiteColor, letterSpacing: 0.2),
    labelMedium: TextStyle(fontFamily: _font, fontSize: 13, fontWeight: FontWeight.w600, color: whiteColor),
    labelSmall: TextStyle(fontFamily: _font, fontSize: 11, fontWeight: FontWeight.w600, color: hintColor, letterSpacing: 0.2),
  );
}
