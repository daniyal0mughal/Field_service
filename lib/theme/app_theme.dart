import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const Color background = Color(0xFF111316);
  static const Color authBackground = Color(0xFF050505);
  static const Color authGradientStart = Color(0xFF0A1925);
  static const Color authGradientMiddle = Color(0xFF0A0A0A);
  static const Color authGradientEnd = Color(0xFF25122C);
  static const Color surfaceContainer = Color(0xFF1E2023);
  static const Color surfaceContainerLow = Color(0xFF1A1C1F);
  static const Color surfaceContainerHigh = Color(0xFF282A2D);
  static const Color surfaceContainerHighest = Color(0xFF333538);
  static const Color authPanel = Color(0xFF333537);
  static const Color fieldFill = Color(0xFF151518);
  static const Color outlineVariant = Color(0xFF3A494A);
  static const Color onSurface = Color(0xFFE2E2E6);
  static const Color onField = Color(0xFFE7EEEE);
  static const Color onSurfaceVariant = Color(0xFFB9CACA);
  static const Color muted = Color(0xFF7E8B90);
  static const Color iconMuted = Color(0xFFC8D3D2);
  static const Color subtleIcon = Color(0xFF829195);
  static const Color link = Color(0xFFD7E1E1);
  static const Color dividerText = Color(0xFF77777D);
  static const Color surfaceTint = Color(0xFF00DCE5);
  static const Color primaryGradientStart = Color(0xFF2BE4E5);
  static const Color primaryGradientEnd = Color(0xFF147FEA);
  static const Color onPrimary = Color(0xFF003739);
  static const Color authButtonText = Color(0xFF063A4C);
  static const Color error = Color(0xFFFFB4AB);
  static const Color errorBg = Color(0xFF3D1A1C);
  static const Color tertiaryFixedDim = Color(0xFFE7C427);
  static const Color tertiaryBg = Color(0xFF3B3200);
  static const Color secondaryContainer = Color(0xFF044F52);
  static const Color onSecondaryContainer = Color(0xFF83BFC3);

  static const Color technicianBackground = Color(0xFF0E1013);
  static const Color technicianSurface = Color(0xFF1A1D21);
  static const Color technicianOutline = Color(0xFF2A2D31);
  static const Color technicianOnSurface = Color(0xFFEDEDEF);
  static const Color technicianOnSurfaceVariant = Color(0xFF9AA3A6);
  static const Color technicianAccent = Color(0xFF1FD8E0);
  static const Color technicianWarning = Color(0xFFE7B84B);
  static const Color technicianDanger = Color(0xFFFF8A80);
}

class AppTheme {
  const AppTheme._();

  static ThemeData get dark {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.surfaceTint,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: AppColors.background,
      useMaterial3: true,
    );
  }
}
