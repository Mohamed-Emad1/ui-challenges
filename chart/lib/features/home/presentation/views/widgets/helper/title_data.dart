import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:ui_challenge/core/utils/colors.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/helper/resposive_helper.dart';

FlTitlesData buildTitlesData(
  List<String> monthLabels,
  BoxConstraints constraints,
) {
  final responsive = ResponsiveHelper(constraints);

  return FlTitlesData(
    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 30,
        getTitlesWidget: (double value, TitleMeta meta) =>
            _buildBottomTitles(value, meta, monthLabels, responsive),
      ),
    ),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        interval: 20,
        reservedSize: 40,
        getTitlesWidget: (double value, TitleMeta meta) =>
            _buildLeftTitles(value, meta, responsive),
      ),
    ),
  );
}

Widget _buildBottomTitles(
  double value,
  TitleMeta meta,
  List<String> monthLabels,
  ResponsiveHelper responsive,
) {
  final index = value.toInt();
  if (index < 0 || index >= monthLabels.length) {
    return const SizedBox.shrink();
  }

  return Padding(
    padding: const EdgeInsets.only(top: 8.0),
    child: Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        monthLabels[index],
        style: TextStyle(
          color: AppColors.textColor.color,
          fontWeight: FontWeight.bold,
          fontSize: responsive.titleFontSize,
        ),
      ),
    ),
  );
}

// Left titles (values)
Widget _buildLeftTitles(
  double value,
  TitleMeta meta,
  ResponsiveHelper responsive,
) {
  return Text(
    value.toInt().toString(),
    style: TextStyle(
      color: AppColors.textColor.color,
      fontWeight: FontWeight.w600,
      fontSize: responsive.titleFontSize,
    ),
  );
}
