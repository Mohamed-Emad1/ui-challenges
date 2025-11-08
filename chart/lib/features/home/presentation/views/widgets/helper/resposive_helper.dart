import 'package:flutter/material.dart';

class ResponsiveHelper {
  final BoxConstraints constraints;

  const ResponsiveHelper(this.constraints);

  // Check device type
  bool get isPhone => constraints.maxWidth < 600;
  bool get isTablet =>
      constraints.maxWidth >= 600 && constraints.maxWidth < 1024;
  bool get isDesktop => constraints.maxWidth >= 1024;

  double get titleFontSize {
    if (isPhone) return 12;
    if (isTablet) return 15;
    return 16; // Desktop
  }

  double get chartAspectRatio {
    if (isPhone) return 1.3;
    if (isTablet) return 1.4;
    return 1.5;
  }
}
