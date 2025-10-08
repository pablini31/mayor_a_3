import 'package:flutter/material.dart';

class AppColorSchemes {
  // Color primario exacto solicitado
  static const Color primaryColor = Color(0xFF340A6B);
  
  // Colores adicionales para el tema
  static const Color darkGrey = Color(0xFF424242);
  static const Color lightGrey = Color(0xFF9E9E9E);
  
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primaryColor,
    onPrimary: Colors.white,
    secondary: Color(0xFF6B4C93),
    onSecondary: Colors.white,
    tertiary: Color(0xFF9C7BB8),
    onTertiary: Colors.white,
    error: Color(0xFFBA1A1A),
    onError: Colors.white,
    surface: Color(0xFFFFFBFE),
    onSurface: Color(0xFF1C1B1F),
    surfaceContainerHighest: Color(0xFFE7E0EC),
    onSurfaceVariant: Color(0xFF49454F),
    outline: Color(0xFF79747E),
    outlineVariant: Color(0xFFCAC4D0),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFF313033),
    onInverseSurface: Color(0xFFF4EFF4),
    inversePrimary: Color(0xFFD0BCFF),
    surfaceTint: primaryColor,
  );
}