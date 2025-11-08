import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:ui_challenge/core/utils/colors.dart';

BarChartRodData makeRodData(double y, Gradient? gradient,double? width ) {
  return BarChartRodData(
    toY: y,
    gradient: gradient ?? GradientColors.firstChart,
    width: width ?? 14,
    borderRadius: BorderRadius.circular(2),
    backDrawRodData: BackgroundBarChartRodData(
      show: true,
      color: const Color(0xFFFCFCFC),
      toY: 140,
    ),
  );
}
