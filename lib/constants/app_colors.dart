import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Black shades
  static const Color primary = Color(0xFF1A1A1A);
  static const Color primaryDark = Color(0xFF0A0A0A);
  static const Color primaryLight = Color(0xFF2A2A2A);

  // Accent Colors - Gray shades
  static const Color accent = Color(0xFF3A3A3A);
  static const Color accentDark = Color(0xFF2A2A2A);
  static const Color accentLight = Color(0xFF4A4A4A);

  // Background Colors - Deep black shades
  static const Color background = Color(0xFF000000);
  static const Color backgroundLight = Color(0xFF0A0A0A);
  static const Color cardBackground = Color(0xFF111111);
  static const Color cardBackgroundLight = Color(0xFF1A1A1A);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFE0E0E0);
  static const Color textTertiary = Color(0xFFB0B0B0);

  // Border Colors - Subtle gray
  static const Color border = Color(0xFF2A2A2A);
  static const Color borderLight = Color(0xFF3A3A3A);

  // Gradient Colors - Professional black gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A1A1A),
      Color(0xFF2A2A2A),
      Color(0xFF252525),
      Color(0xFF1A1A1A),
    ],
    stops: [0.0, 0.3, 0.7, 1.0],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF2A2A2A),
      Color(0xFF3A3A3A),
      Color(0xFF353535),
      Color(0xFF2A2A2A),
    ],
    stops: [0.0, 0.3, 0.7, 1.0],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF000000),
      Color(0xFF0A0A0A),
      Color(0xFF0F0F0F),
      Color(0xFF1A1A1A),
    ],
    stops: [0.0, 0.3, 0.6, 1.0],
  );

  // Glassmorphism gradient for cards
  static const LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A1A1A),
      Color(0xFF151515),
      Color(0xFF111111),
    ],
    stops: [0.0, 0.5, 1.0],
  );

  // Professional card gradient with depth
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF181818),
      Color(0xFF121212),
      Color(0xFF0F0F0F),
      Color(0xFF121212),
      Color(0xFF181818),
    ],
    stops: [0.0, 0.25, 0.5, 0.75, 1.0],
  );

  // Sophisticated button gradient
  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF2A2A2A),
      Color(0xFF3A3A3A),
      Color(0xFF323232),
      Color(0xFF2A2A2A),
    ],
    stops: [0.0, 0.4, 0.6, 1.0],
  );

  // Premium dark gradient for backgrounds
  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF000000),
      Color(0xFF050505),
      Color(0xFF0A0A0A),
      Color(0xFF0F0F0F),
      Color(0xFF0A0A0A),
      Color(0xFF050505),
      Color(0xFF000000),
    ],
    stops: [0.0, 0.2, 0.4, 0.5, 0.6, 0.8, 1.0],
  );

  // Radial gradient for depth effects
  static RadialGradient depthRadialGradient(Alignment center) => RadialGradient(
    center: center,
    radius: 1.2,
    colors: [
      const Color(0xFF2A2A2A).withOpacity(0.8),
      const Color(0xFF1A1A1A).withOpacity(0.6),
      const Color(0xFF0F0F0F).withOpacity(0.4),
      const Color(0xFF000000).withOpacity(0.2),
    ],
    stops: const [0.0, 0.4, 0.7, 1.0],
  );

  // Elegant border gradient
  static const LinearGradient borderGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF3A3A3A),
      Color(0xFF2A2A2A),
      Color(0xFF1A1A1A),
      Color(0xFF2A2A2A),
      Color(0xFF3A3A3A),
    ],
    stops: [0.0, 0.25, 0.5, 0.75, 1.0],
  );

  // Professional overlay gradient
  static const LinearGradient overlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x00000000),
      Color(0x1A000000),
      Color(0x4D000000),
      Color(0x80000000),
      Color(0xB3000000),
    ],
    stops: [0.0, 0.3, 0.6, 0.85, 1.0],
  );

  // Shadow Colors
  static BoxShadow get cardShadow => BoxShadow(
    color: Colors.black.withOpacity(0.2),
    blurRadius: 10,
    offset: const Offset(0, 4),
    spreadRadius: 0,
  );

  static BoxShadow get cardShadowHover => BoxShadow(
    color: Colors.white.withOpacity(0.1),
    blurRadius: 15,
    offset: const Offset(0, 6),
    spreadRadius: 0,
  );

  static BoxShadow get sectionShadow => BoxShadow(
    color: Colors.black.withOpacity(0.15),
    blurRadius: 15,
    offset: const Offset(0, 2),
  );
}
