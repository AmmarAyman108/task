import 'package:flutter/material.dart';

class ColorsSchemeManager {
  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFFEFEFEF),
    onPrimary: Color(0xFF002E5B),
    primaryContainer: Color(0xFF000000),
    secondary: Color(0xFF4C4F54),
    onSecondary: Color(0xFFFFFFFF),
    error: Color(0xFFEF2D28),
    onError: Color(0xFF191919),
    surface: Color(0xFFFFFFFF),
    surfaceContainer: Color(0xFF5E5E5E),
    onSurface: Color(0xFF4C4F54),
    scrim: Color(0xFFFBFBFB),
    outline: Color(0xFFE0E0E0),
    tertiary: Color(0xFF3B3B3B),
    onInverseSurface: Color(0xFF4E6D40),
    primaryFixedDim: Color(0xFF75A460),
  );

  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFEFEFEF),
    onPrimary: Color(0xFF002E5B),
    primaryContainer: Color(0xFF000000),
    secondary: Color(0xFF4C4F54),
    onSecondary: Color(0xFFFFFFFF),
    error: Color(0xFFEF2D28),
    onError: Color(0xFF191919),
    surface: Color(0xFFFFFFFF),
    surfaceContainer: Color(0xFF5E5E5E),
    onSurface: Color(0xFF4C4F54),
    scrim: Color(0xFFFBFBFB),
    outline: Color(0xFFE0E0E0),
    tertiary: Color(0xFF3B3B3B),
    onInverseSurface: Color(0xFF4E6D40),
    primaryFixedDim: Color(0xFF75A460),
  );
}
