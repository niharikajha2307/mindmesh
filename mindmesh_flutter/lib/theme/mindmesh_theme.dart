// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Bright, playful party-game theme for MindMesh.
class MindMeshTheme {
  const MindMeshTheme._();

  // Vibrant backdrop gradient colors
  static const Color skyTop = Color(0xFF38BDF8);
  static const Color royalMid = Color(0xFF4F46E5);
  static const Color indigoBottom = Color(0xFF7C3AED);

  // Crisp comic ink & card surfaces
  static const Color ink = Color(0xFF1E1B4B);
  static const Color inkSoft = Color(0xFF4C4A75);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color cardSoft = Color(0xFFF3F6FF);
  static const Color cardYellow = Color(0xFFFFF8DB);
  static const Color cardMint = Color(0xFFE6FFF0);
  static const Color cardLavender = Color(0xFFF3EEFF);
  static const Color cardCoral = Color(0xFFFFEEF0);

  // Candy accents
  static const Color sunnyYellow = Color(0xFFFFD43B);
  static const Color sunnyYellowDark = Color(0xFFD99E00);
  static const Color skyBlue = Color(0xFF3B82F6);
  static const Color skyBlueDark = Color(0xFF1D4ED8);
  static const Color berryPurple = Color(0xFF9333EA);
  static const Color berryPurpleDark = Color(0xFF6B21A8);
  static const Color mintGreen = Color(0xFF22C55E);
  static const Color mintGreenDark = Color(0xFF15803D);
  static const Color coralRed = Color(0xFFFF5A5F);
  static const Color coralRedDark = Color(0xFFC8282D);
  static const Color tangerine = Color(0xFFFF922B);
  static const Color bubblePink = Color(0xFFFF66B2);

  // Compatibility aliases used across existing screens
  static const Color background = royalMid;
  static const Color surface = cardSurface;
  static const Color surfaceElevated = cardSoft;
  static const Color border = ink;
  static const Color accentBlue = skyBlue;
  static const Color accentViolet = berryPurple;
  static const Color textPrimary = ink;
  static const Color textSecondary = inkSoft;
  static const Color success = mintGreen;
  static const Color danger = coralRed;

  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: true);
    final textTheme = GoogleFonts.fredokaTextTheme(base.textTheme).apply(
      bodyColor: ink,
      displayColor: ink,
    );

    return base.copyWith(
      scaffoldBackgroundColor: royalMid,
      colorScheme: const ColorScheme.light(
        primary: skyBlue,
        secondary: berryPurple,
        tertiary: sunnyYellow,
        surface: cardSurface,
        onSurface: ink,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        error: coralRed,
        onError: Colors.white,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: Colors.white,
          fontSize: 22,
          shadows: const [
            Shadow(
              color: Color(0x551E1B4B),
              offset: Offset(0, 2),
              blurRadius: 0,
            ),
          ],
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      cardTheme: CardThemeData(
        color: cardSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: ink, width: 2.8),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardSoft,
        hintStyle: textTheme.bodyLarge?.copyWith(
          color: inkSoft.withValues(alpha: 0.7),
          fontWeight: FontWeight.w500,
        ),
        labelStyle: textTheme.labelLarge?.copyWith(
          color: inkSoft,
          fontWeight: FontWeight.w600,
        ),
        prefixIconColor: skyBlue,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: ink, width: 2.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: ink, width: 2.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: berryPurple, width: 3.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: coralRed, width: 2.8),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ink,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: sunnyYellow,
      ),
    );
  }
}
