import 'package:flutter/material.dart';

import 'colors.dart';

ThemeData buildPulseTheme() {
  const scheme = ColorScheme.dark(
    primary: PulseColors.accent,
    onPrimary: PulseColors.onAccent,
    secondary: PulseColors.accent,
    onSecondary: PulseColors.onAccent,
    surface: PulseColors.surface,
    onSurface: PulseColors.textPrimary,
    surfaceContainerHighest: PulseColors.surface,
    onSurfaceVariant: PulseColors.textSecondary,
    outline: PulseColors.textMuted,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: scheme,
    scaffoldBackgroundColor: PulseColors.background,
    fontFamily: 'Manrope',
    splashFactory: InkRipple.splashFactory,
  );
}
