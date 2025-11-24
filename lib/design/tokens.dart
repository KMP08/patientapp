import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ========= COLORS =========
/// Mirrors your CSS tokens + provides aliases used in widgets
class AppColors {
  // Base
  static const background = Color(0xFFF8FDF8); // --background
  static const foreground = Color(0xFF122810); // --foreground

  // Brand palette
  static const primary = Color(0xFF537E72); // --primary
  static const secondary = Color(0xFF9CC97F); // --secondary
  static const accent = Color(0xFF90B78F); // --accent
  static const muted = Color(0xFFCDECB8); // --muted

  // Foregrounds
  static const primaryFg = Color(0xFFFFFFFF); // --primary-foreground
  static const secondaryFg = Color(0xFF122810); // --secondary-foreground
  static const accentFg = Color(0xFF122810); // --accent-foreground
  static const mutedFg = Color(0xFF537E72); // --muted-foreground

  // Cards & popovers
  static const card = Color(0xFFFFFFFF); // --card
  static const cardFg = Color(0xFF122810); // --card-foreground
  static const popover = Color(0xFFFFFFFF); // --popover
  static const popoverFg = Color(0xFF122810); // --popover-foreground

  // Status
  static const destructive = Color(0xFFD4183D); // --destructive
  static const destructiveFg = Color(0xFFFFFFFF);

  // UI chrome
  static const border = Color.fromRGBO(83, 126, 114, 0.20); // --border
  static const inputBg = Color(0xFFF0F7F0); // --input-background
  static const switchBg = Color(0xFFCDECB8); // --switch-background
  static const ring = Color(0xFF537E72); // --ring

  // Convenience
  static const white = Colors.white;
  static const black = Colors.black;

  /// ---- Aliases (para backward compatibility sa earlier files) ----
  static const primaryForeground = primaryFg;
  static const secondaryForeground = secondaryFg;
  static const accentForeground = accentFg;
  static const mutedForeground = mutedFg;
}

/// ========= RADII =========
class AppRadius {
  static const double sm = 12; // calc(var(--radius) - 4px) ~ 12
  static const double md = 14; // calc(var(--radius) - 2px) ~ 14
  static const double lg =
      16; // var(--radius)            ~ 16 (rounded-xl equiv)
  static const double xl = 20; // var(--radius) + 4px      ~ 20
  static const double pill = 999;
}

/// ========= SHADOWS =========
class AppShadows {
  /// Subtle card shadow (approx of Tailwind/shadcn defaults used in Figma)
  static const soft = [
    BoxShadow(color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 12)),
  ];

  /// Small soft shadow for floating elements
  static const small = [
    BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 6)),
  ];
}

/// ========= TYPOGRAPHY =========
class AppText {
  // Brand header sa login
  static TextStyle get brandTitle => GoogleFonts.inter(
    fontSize: 32,
    height: 1.1,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.3,
    color: AppColors.white,
  );

  static TextStyle get brandSub => GoogleFonts.inter(
    fontSize: 14.5,
    height: 1.45,
    fontWeight: FontWeight.w500,
    color: AppColors.white.withOpacity(.9),
  );

  // Splash / large white title
  static TextStyle get splashTitle => GoogleFonts.inter(
    fontSize: 28,
    height: 1.15,
    fontWeight: FontWeight.w800,
    color: AppColors.white,
    letterSpacing: -0.2,
  );

  static TextStyle get splashBody => GoogleFonts.inter(
    fontSize: 15.5,
    height: 1.5,
    fontWeight: FontWeight.w500,
    color: AppColors.white.withOpacity(0.92),
  );

  // Card title (foreground)
  static TextStyle get cardTitle => GoogleFonts.inter(
    fontSize: 22,
    height: 1.2,
    fontWeight: FontWeight.w800,
    color: AppColors.foreground,
  );

  // Section labels (forms)
  static TextStyle get label => GoogleFonts.inter(
    fontSize: 14,
    height: 1.2,
    fontWeight: FontWeight.w700,
    color: AppColors.foreground,
  );

  // Body text default (foreground)
  static TextStyle get body =>
      GoogleFonts.inter(fontSize: 14, height: 1.5, color: AppColors.foreground);

  // Muted body
  static TextStyle get bodyMuted =>
      GoogleFonts.inter(fontSize: 13, height: 1.4, color: AppColors.mutedFg);

  // Button label default
  static TextStyle get button => GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );
}

/// ========= GRADIENTS / HELPERS =========
class AppGradients {
  /// Background gradient used on splash/login
  static const bg = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.primary, AppColors.accent, AppColors.secondary],
  );

  /// Appointment card gradient (from-primary to-accent)
  static const appointment = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.primary, AppColors.accent],
  );
}
