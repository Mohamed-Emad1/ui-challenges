import 'package:flutter/material.dart';

enum AppColors {
  primaryColor(Color(0xFF6200EA)),
  secondaryColor(Color(0xFF03DAC6)),
  accentColor(Color(0xFFFFAB5E)),
  textColor(Color(0xFF616161));

  final Color color;

  const AppColors(this.color);
}

abstract class GradientColors {
  static const LinearGradient firstChart = LinearGradient(
    colors: [Color(0xFFFFAB5E), Color(0xFFFFD336)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondChart = LinearGradient(
    colors: [
      Color(0xFF1726AB), // Changed!
      Color(0xFF364AFF), // Changed!
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient thirdChart = LinearGradient(
    colors: [
      Color.fromARGB(255, 46, 142, 226),
      Color.fromARGB(255, 32, 103, 186),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient fourthChart = LinearGradient(
    colors: [Color(0xFFFF26B5), Color(0xFFFF5B5B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
