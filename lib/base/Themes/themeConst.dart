import 'package:material_ui/material_ui.dart';

import '../Consts/colors.dart';
import 'themeCustomed.dart';

class TAppTheme {
  TAppTheme._();

  static const String _font = "Manrope";

  /// ─── Thème clair ─────────────────────────────────────────────────────────
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    fontFamily: _font,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: bgColor,
    canvasColor: whiteColor,
    splashColor: primaryLightColor,
    highlightColor: primaryLightColor,
    textTheme: TTextTheme.lightTextTheme,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
      primary: primaryColor,
      secondary: secondaryColor,
      surface: whiteColor,
      error: errorColor,
      onPrimary: whiteColor,
      onSecondary: whiteColor,
      onSurface: textColor,
      onError: whiteColor,
    ).copyWith(surfaceContainerLowest: whiteColor, surfaceContainerLow: whiteColor),

    appBarTheme: AppBarTheme(
      backgroundColor: bgColor,
      foregroundColor: textColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TTextTheme.lightTextTheme.titleLarge,
      iconTheme: IconThemeData(color: textColor),
    ),

    dividerTheme: DividerThemeData(color: dividerColor, thickness: 1, space: 1),

    chipTheme: ChipThemeData(
      backgroundColor: whiteColor,
      selectedColor: primaryColor,
      side: const BorderSide(color: borderColor),
      labelStyle: TTextTheme.lightTextTheme.labelMedium,
      showCheckmark: false,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: whiteColor,
      hintStyle: const TextStyle(fontFamily: _font, fontSize: 14, color: hintColor, fontWeight: FontWeight.w400),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: primaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: errorColor, width: 1.5),
      ),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: darkColor,
      contentTextStyle: TTextTheme.lightTextTheme.bodyMedium!.copyWith(color: whiteColor),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: whiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      titleTextStyle: TTextTheme.lightTextTheme.headlineSmall,
      contentTextStyle: TTextTheme.lightTextTheme.bodyMedium,
    ),
  );

  /// ─── Thème sombre (automatique selon le réglage du téléphone) ────────────
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    fontFamily: _font,
    primaryColor: secondaryColor,
    scaffoldBackgroundColor: darkColor,
    canvasColor: const Color(0xFF22303E),
    splashColor: const Color(0xFF2A3B4C),
    highlightColor: const Color(0xFF2A3B4C),
    textTheme: TTextTheme.darkTextTheme,
    colorScheme: ColorScheme.fromSeed(
      seedColor: secondaryColor,
      brightness: Brightness.dark,
      primary: secondaryColor,
      secondary: secondaryColor,
      surface: const Color(0xFF22303E),
      error: errorColor,
      onPrimary: whiteColor,
      onSecondary: whiteColor,
      onSurface: whiteColor,
      onError: whiteColor,
    ).copyWith(surfaceContainerLowest: const Color(0xFF19232D), surfaceContainerLow: const Color(0xFF22303E)),

    appBarTheme: AppBarTheme(
      backgroundColor: darkColor,
      foregroundColor: whiteColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TTextTheme.darkTextTheme.titleLarge,
      iconTheme: const IconThemeData(color: whiteColor),
    ),

    dividerTheme: const DividerThemeData(color: Color(0xFF2A3B4C), thickness: 1, space: 1),

    chipTheme: ChipThemeData(
      backgroundColor: const Color(0xFF22303E),
      selectedColor: primaryColor,
      side: const BorderSide(color: Color(0xFF2A3B4C)),
      labelStyle: TTextTheme.darkTextTheme.labelMedium,
      showCheckmark: false,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF22303E),
      hintStyle: const TextStyle(fontFamily: _font, fontSize: 14, color: hintColor, fontWeight: FontWeight.w400),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF2A3B4C)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF2A3B4C)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: secondaryColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: errorColor, width: 1.5),
      ),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: darkColor,
      contentTextStyle: TTextTheme.darkTextTheme.bodyMedium!.copyWith(color: whiteColor),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: const Color(0xFF22303E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      titleTextStyle: TTextTheme.darkTextTheme.headlineSmall,
      contentTextStyle: TTextTheme.darkTextTheme.bodyMedium,
    ),
  );
}
