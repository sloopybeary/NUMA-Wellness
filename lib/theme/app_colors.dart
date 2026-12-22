import 'package:flutter/material.dart';

/// NUMA Color System
///
/// Based on NUMA proposal color palette:
/// - Mindful Brown
/// - Optimistic Gray
/// - Serenity Green
/// - Empathy Orange
/// - Zen Yellow
/// - Kind Purple
class AppColors {
  AppColors._();

  // =========================================================
  // NUMA CANONICAL PALETTE
  // =========================================================

  // Mindful Brown
  static const Color brown100 = Color(0xFF372315);
  static const Color brown90 = Color(0xFF372315);
  static const Color brown80 = Color(0xFF4F3422);
  static const Color brown70 = Color(0xFF704A33);
  static const Color brown60 = Color(0xFF926247);
  static const Color brown50 = Color(0xFFAC836C);
  static const Color brown40 = Color(0xFFC0A091);
  static const Color brown30 = Color(0xFFD6C2B8);
  static const Color brown20 = Color(0xFFE8DDD9);
  static const Color brown10 = Color(0xFFF7F4F2);

  // Optimistic Gray
  static const Color gray100 = Color(0xFF161513);
  static const Color gray90 = Color(0xFF292723);
  static const Color gray80 = Color(0xFF3C3A36);
  static const Color gray70 = Color(0xFF5A554E);
  static const Color gray60 = Color(0xFF736B66);
  static const Color gray50 = Color(0xFF928D86);
  static const Color gray40 = Color(0xFFACA9A5);
  static const Color gray30 = Color(0xFFC9C7C5);
  static const Color gray20 = Color(0xFFE1E1E0);
  static const Color gray10 = Color(0xFFF5F5F5);

  // Serenity Green
  static const Color green100 = Color(0xFF191E10);
  static const Color green90 = Color(0xFF29321A);
  static const Color green80 = Color(0xFF3D4A26);
  static const Color green70 = Color(0xFF5A6B38);
  static const Color green60 = Color(0xFF7D944D);
  static const Color green50 = Color(0xFF9BB068);
  static const Color green40 = Color(0xFFB4C48D);
  static const Color green30 = Color(0xFFCDD9B5);
  static const Color green20 = Color(0xFFE5EAD7);
  static const Color green10 = Color(0xFFF2F5EB);

  // Empathy Orange
  static const Color orange100 = Color(0xFF2F1200);
  static const Color orange90 = Color(0xFF432500);
  static const Color orange80 = Color(0xFF663600);
  static const Color orange70 = Color(0xFF894700);
  static const Color orange60 = Color(0xFFAA5500);
  static const Color orange50 = Color(0xFFC96100);
  static const Color orange40 = Color(0xFFED7E1C);
  static const Color orange30 = Color(0xFFFFA360);
  static const Color orange20 = Color(0xFFFFC89E);
  static const Color orange10 = Color(0xFFFFEFE2);

  // Zen Yellow
  static const Color yellow100 = Color(0xFF2F2E00);
  static const Color yellow90 = Color(0xFF4D3C00);
  static const Color yellow80 = Color(0xFF705600);
  static const Color yellow70 = Color(0xFFA37A00);
  static const Color yellow60 = Color(0xFFE0A500);
  static const Color yellow50 = Color(0xFFFFBD1A);
  static const Color yellow40 = Color(0xFFFFCE5C);
  static const Color yellow30 = Color(0xFFFFDB8F);
  static const Color yellow20 = Color(0xFFFFEBC2);
  static const Color yellow10 = Color(0xFFFFF4E0);

  // Kind Purple
  static const Color purple100 = Color(0xFF101324);
  static const Color purple90 = Color(0xFF292350);
  static const Color purple80 = Color(0xFF3C357C);
  static const Color purple70 = Color(0xFF5349A5);
  static const Color purple60 = Color(0xFF6C5FC6);
  static const Color purple50 = Color(0xFF8978E3);
  static const Color purple40 = Color(0xFFA694F5);
  static const Color purple30 = Color(0xFFC2B1FF);
  static const Color purple20 = Color(0xFFDDD1FF);
  static const Color purple10 = Color(0xFFF6F1FF);

  // =========================================================
  // MAIN APP TOKENS - LIGHT MODE
  // =========================================================

  // More readable main colors
  static const Color primaryBrown = brown100;
  static const Color primaryGreen = green80;
  static const Color primaryOrange = orange60;
  static const Color primaryYellow = yellow70;
  static const Color primaryPurple = purple70;

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Light backgrounds
  static const Color cream = brown10;
  static const Color cardBackground = white;

  // Soft background tokens
  static const Color warmLavender = purple10;
  static const Color softPeach = orange10;
  static const Color mistBlue = green10;
  static const Color paleLilac = purple20;
  static const Color lightBlush = yellow10;

  // Light gradients
  static const splashGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brown10, green10, yellow10],
  );

  static const loginGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [brown10, purple10],
  );

  static const homeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brown10, yellow10],
  );

  // Light text colors
  static const Color textPrimary = brown100;
  static const Color textSecondary = brown80;
  static const Color textTertiary = gray70;
  static const Color textOnDark = white;

  // Light misc
  static const Color frostedGlass = Color(0xF2FFFFFF);
  static const Color frostedGlassBorder = brown20;
  static const Color divider = brown30;
  static const Color inputBorder = brown40;
  static const Color inputFocusBorder = green80;
  static const Color shadow = Color(0x22372315);

  // =========================================================
  // DARK MODE TOKENS
  // =========================================================

  // Soft dark surfaces, not pure black
  static const Color darkBg = Color(0xFF161513);
  static const Color darkBgSecondary = Color(0xFF1F1D1A);
  static const Color darkSurface = Color(0xFF292723);
  static const Color darkCard = Color(0xFF292723);
  static const Color darkCardBorder = Color(0xFF5A554E);

  // Dark mode text
  static const Color darkTextPrimary = gray10;
  static const Color darkTextSecondary = gray20;
  static const Color darkTextTertiary = gray40;

  // Dark mode accents should be lighter so they show on dark background
  static const Color darkAccentGreen = green40;
  static const Color darkAccentPurple = purple40;
  static const Color darkAccentOrange = orange40;
  static const Color darkAccentYellow = yellow40;

  // Dark misc
  static const Color darkDivider = gray70;
  static const Color darkShadow = Color(0x66000000);

  // =========================================================
  // ACCENT ALIASES
  // =========================================================

  static const Color sageGreen = primaryGreen;
  static const Color warmCoral = primaryOrange;
  static const Color softIndigo = primaryPurple;

  // Legacy aliases supaya screen lama tak error
  static const Color ink304057 = brown100;
  static const Color coralDa5e5a = orange40;
  static const Color orangeE2814d = orange50;
  static const Color amberFdb903 = yellow50;

  // =========================================================
  // SHADOWS
  // =========================================================

  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: shadow,
          blurRadius: 24,
          offset: const Offset(0, 8),
          spreadRadius: 0,
        ),
      ];

  static List<BoxShadow> get subtleShadow => [
        BoxShadow(
          color: shadow,
          blurRadius: 16,
          offset: const Offset(0, 4),
          spreadRadius: 0,
        ),
      ];

  static List<BoxShadow> get darkSoftShadow => [
        BoxShadow(
          color: darkShadow,
          blurRadius: 24,
          offset: const Offset(0, 8),
          spreadRadius: 0,
        ),
      ];

  // =========================================================
  // CONTEXT-AWARE HELPERS
  // =========================================================

  static Color bg(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkBg : cream;

  static Color card(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkCard
          : cardBackground;

  static Color cardBorder(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkCardBorder
          : divider;

  static Color primary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkTextPrimary
          : textPrimary;

  static Color secondary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkTextSecondary
          : textSecondary;

  static Color tertiary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkTextTertiary
          : textTertiary;

  static Color dividerColor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkDivider : divider;

  static Color shadowColor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkShadow : shadow;

  static List<BoxShadow> cardShadow(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? darkSoftShadow
          : subtleShadow;

  static Color frosted(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? const Color(0x33292723)
          : frostedGlass;

  static Color frostedBorder(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? const Color(0x55FFFFFF)
          : frostedGlassBorder;

  static List<Color> bgGradient(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? [darkBg, darkBgSecondary]
          : [cream, lightBlush];

  static List<Color> bgGradientAlt(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? [darkBgSecondary, darkSurface]
          : [paleLilac, softPeach];
}