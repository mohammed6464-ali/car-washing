import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppShadows {
  static List<BoxShadow> cardSoft = [
    BoxShadow(
      color: AppColors.navy.withValues(alpha: 0.08),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> cardMedium = [
    BoxShadow(
      color: AppColors.navy.withValues(alpha: 0.12),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> glowBlue = [
    BoxShadow(
      color: AppColors.accentBlue.withValues(alpha: 0.35),
      blurRadius: 16,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> glowPurple = [
    BoxShadow(
      color: const Color(0xFF7C3AED).withValues(alpha: 0.4),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];
}
