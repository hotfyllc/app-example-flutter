import 'package:flutter/material.dart';

import 'colors.dart';

const String _grotesk = 'SpaceGrotesk';
const String _manrope = 'Manrope';

class PulseText {
  PulseText._();

  static const TextStyle onboardingTitle = TextStyle(
    fontFamily: _grotesk,
    fontSize: 30,
    height: 34 / 30,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: PulseColors.textPrimary,
  );

  static const TextStyle screenTitle = TextStyle(
    fontFamily: _grotesk,
    fontSize: 27,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: PulseColors.textPrimary,
  );

  static const TextStyle brand = TextStyle(
    fontFamily: _grotesk,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.5,
    color: PulseColors.textPrimary,
  );

  static const TextStyle heroNumber = TextStyle(
    fontFamily: _grotesk,
    fontSize: 46,
    fontWeight: FontWeight.w700,
    letterSpacing: -1,
    color: PulseColors.textPrimary,
  );

  static const TextStyle ringPercent = TextStyle(
    fontFamily: _grotesk,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: PulseColors.textPrimary,
  );

  static const TextStyle statNumber = TextStyle(
    fontFamily: _grotesk,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: PulseColors.textPrimary,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: _grotesk,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: PulseColors.textPrimary,
  );

  static const TextStyle goalName = TextStyle(
    fontFamily: _grotesk,
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: PulseColors.textPrimary,
  );

  static const TextStyle exerciseName = TextStyle(
    fontFamily: _grotesk,
    fontSize: 15.5,
    fontWeight: FontWeight.w600,
    color: PulseColors.textPrimary,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: _grotesk,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: PulseColors.onAccent,
  );

  static const TextStyle points = TextStyle(
    fontFamily: _grotesk,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: PulseColors.accent,
  );

  static const TextStyle pointsChip = TextStyle(
    fontFamily: _grotesk,
    fontSize: 13.5,
    fontWeight: FontWeight.w700,
    color: PulseColors.textPrimary,
  );

  static const TextStyle bannerTitle = TextStyle(
    fontFamily: _grotesk,
    fontSize: 14.5,
    fontWeight: FontWeight.w600,
    color: PulseColors.textPrimary,
  );

  static const TextStyle streakValue = TextStyle(
    fontFamily: _grotesk,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: PulseColors.accent,
  );

  static const TextStyle body = TextStyle(
    fontFamily: _manrope,
    fontSize: 15.5,
    height: 24 / 15.5,
    fontWeight: FontWeight.w400,
    color: PulseColors.textSecondary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _manrope,
    fontSize: 14.5,
    height: 21 / 14.5,
    fontWeight: FontWeight.w400,
    color: PulseColors.textSecondary,
  );

  static const TextStyle meta = TextStyle(
    fontFamily: _manrope,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: PulseColors.textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: _manrope,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: PulseColors.textMuted,
  );

  static const TextStyle statLabel = TextStyle(
    fontFamily: _manrope,
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    color: PulseColors.textSecondary,
  );

  static const TextStyle cardSub = TextStyle(
    fontFamily: _manrope,
    fontSize: 13.5,
    height: 19 / 13.5,
    fontWeight: FontWeight.w400,
    color: PulseColors.textSecondary,
  );

  static const TextStyle greeting = TextStyle(
    fontFamily: _manrope,
    fontSize: 13.5,
    fontWeight: FontWeight.w500,
    color: PulseColors.textSecondary,
  );

  static const TextStyle overline = TextStyle(
    fontFamily: _manrope,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.4,
    color: PulseColors.accent,
  );

  static const TextStyle chip = TextStyle(
    fontFamily: _manrope,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: PulseColors.accent,
  );

  static const TextStyle label12 = TextStyle(
    fontFamily: _manrope,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: PulseColors.textMuted,
  );

  static const TextStyle navLabel = TextStyle(
    fontFamily: _manrope,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: PulseColors.textMuted,
  );

  static const TextStyle action = TextStyle(
    fontFamily: _manrope,
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    color: PulseColors.accent,
  );

  static const TextStyle button = TextStyle(
    fontFamily: _manrope,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: PulseColors.textMuted,
  );

  static const TextStyle skip = TextStyle(
    fontFamily: _manrope,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: PulseColors.textMuted,
  );
}
