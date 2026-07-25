import 'package:flutter/material.dart';

class AppColors {
  static const Color blushPink = Color(0xFFFCE4EC);
  static const Color rosePink = Color(0xFFF8BBD0);
  static const Color luxuryPink = Color(0xFFF48FB1);
  static const Color darkText = Color(0xFF3A2E39);
  static const Color lightText = Color(0xFF8A7B85);

  static const LinearGradient perfumeGradient = LinearGradient(
    colors: [
      Color(0xFFFCE4EC),
      Color(0xFFF8BBD0),
      Color(0xFFF48FB1),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}