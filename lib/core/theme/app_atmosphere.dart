import 'package:flutter/material.dart';

class AppAtmosphere {
  const AppAtmosphere({
    required this.background,
    required this.backgroundElevated,
    required this.orbs,
    required this.glassFill,
    required this.glassBorder,
    required this.highlight,
    required this.glow,
    required this.dialogFill,
    required this.blurSigma,
    this.isLight = false,
    this.glassTintAlpha = 0.38,
    this.thickness = 22,
    this.refractiveIndex = 1.2,
    this.chromaticAberration = 0.015,
    this.saturation = 1.32,
    this.lightIntensity = 0.55,
    this.ambientStrength = 0.12,
  });

  final Color background;
  final Color backgroundElevated;
  final List<Color> orbs;
  final Color glassFill;
  final Color glassBorder;
  final Color highlight;
  final Color glow;
  final Color dialogFill;
  final double blurSigma;
  final bool isLight;
  final double glassTintAlpha;
  final double thickness;
  final double refractiveIndex;
  final double chromaticAberration;
  final double saturation;
  final double lightIntensity;
  final double ambientStrength;

  static const AppAtmosphere glass = AppAtmosphere(
    background: Color(0xFF050914),
    backgroundElevated: Color(0xFF0D1630),
    orbs: <Color>[
      Color(0xFF245BFF),
      Color(0xFF8438E8),
      Color(0xFFE34B88),
      Color(0xFF00A99D),
    ],
    glassFill: Color(0xFF17243B),
    glassBorder: Color(0xFFBFD2FF),
    highlight: Color(0xFFF4F7FF),
    glow: Color(0xFF617DFF),
    dialogFill: Color(0xFF101A2D),
    blurSigma: 24,
    isLight: false,
    glassTintAlpha: 0.40,
    thickness: 22,
    refractiveIndex: 1.20,
    chromaticAberration: 0.016,
    saturation: 1.32,
    lightIntensity: 0.55,
    ambientStrength: 0.10,
  );

  static const AppAtmosphere geminiLight = AppAtmosphere(
    background: Color(0xFFF3F6FC),
    backgroundElevated: Color(0xFFE8EFFC),
    orbs: <Color>[
      Color(0xFF4285F4),
      Color(0xFF8B5CF6),
      Color(0xFF22D3EE),
      Color(0xFFF472B6),
    ],
    glassFill: Color(0xFFFFFFFF),
    glassBorder: Color(0xFFFFFFFF),
    highlight: Color(0xFFFFFFFF),
    glow: Color(0xFF5B8DEF),
    dialogFill: Color(0xFFF7F9FE),
    blurSigma: 26,
    isLight: true,
    glassTintAlpha: 0.44,
    thickness: 22,
    refractiveIndex: 1.18,
    chromaticAberration: 0.014,
    saturation: 1.24,
    lightIntensity: 0.65,
    ambientStrength: 0.16,
  );

  static const AppAtmosphere geminiDark = AppAtmosphere(
    background: Color(0xFF060913),
    backgroundElevated: Color(0xFF0E1528),
    orbs: <Color>[
      Color(0xFF2563EB),
      Color(0xFF7C3AED),
      Color(0xFF06B6D4),
      Color(0xFFEC4899),
    ],
    glassFill: Color(0xFF121B30),
    glassBorder: Color(0xFFD6E4FF),
    highlight: Color(0xFFF8FAFF),
    glow: Color(0xFF4F86FF),
    dialogFill: Color(0xFF0D1424),
    blurSigma: 26,
    isLight: false,
    glassTintAlpha: 0.36,
    thickness: 24,
    refractiveIndex: 1.22,
    chromaticAberration: 0.020,
    saturation: 1.38,
    lightIntensity: 0.58,
    ambientStrength: 0.10,
  );
}
