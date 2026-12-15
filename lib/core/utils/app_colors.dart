import 'package:flutter/material.dart';

enum AppColors {
  primary(Color(0xFF25B67A)),
  primaryContainer(Color(0xFFC0FFD8)),
  surface(Color(0xFFFAFAFA)),
  outline(Color(0xFFE5E2E1)),
  success(Color(0xFF006C45)),
  warning(Color(0xFF925400)),
  error(Color(0xFFB81E26)),
  errorContainer(Color(0xFFFFDAD7)),
  freshGreen(Color(0xFF25B67A)),
  inkBlack(Color(0xFF1A1A1A)),
  lightGray(Color(0xFFF3F4F4)),
  mutedGray(Color(0xFF8A8A8A)),
  outlineStrong(Color(0xFFC8C6C5)),
  primaryDeep(Color(0xFF006C45)),
  softWhite(Color(0xFFFAFAFA)),
  surfaceCard(Color(0xFFF3F4F4)),
  primaryTextColor(Color(0xFFE5E2E1));

  const AppColors(this.color);

  final Color color;
}
