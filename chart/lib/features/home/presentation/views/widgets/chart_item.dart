import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/helper/is_dark.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/helper/make_rod.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/helper/title_data.dart';

class ChartItem extends StatelessWidget {
  const ChartItem({
    super.key,
    required this.monthlyData,
    required this.monthLabels,
    this.barWidth = 14,
    required this.gradientColor, required this.constrains,
  });

  final List<double> monthlyData;
  final List<String> monthLabels;
  final double? barWidth;
  final Gradient gradientColor;
    final BoxConstraints constrains;

  // Chart data - can be moved to a separate model/service later

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        gridData: _buildGridData(context),
        borderData: _buildBorderData(),
        backgroundColor: isDarkMode(context)
            ? const Color(0xFF222222)
            : Colors.white,
        barGroups: _buildBarGroups(),
        titlesData: buildTitlesData(monthLabels,constrains),
        maxY: 140,
      ),
    );
  }

  // Grid configuration
  FlGridData _buildGridData(context) {
    return FlGridData(
      show: true,
      drawVerticalLine: false,
      horizontalInterval: 20,
      getDrawingHorizontalLine: (value) {
        return FlLine(
          color: isDarkMode(context)
              ? const Color(0xFF222222)
              : Color(0xFFEFEFEF),
          strokeWidth: 1,
        );
      },
    );
  }

  // Border configuration
  FlBorderData _buildBorderData() {
    return FlBorderData(
      show: true,
      border: Border(
        bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        left: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
    );
  }

  // Build bar groups from data
  List<BarChartGroupData> _buildBarGroups() {
    return List.generate(
      monthlyData.length,
      (index) => BarChartGroupData(
        x: index,
        barRods: [makeRodData(monthlyData[index], gradientColor, barWidth)],
      ),
    );
  }



  // Titles configuration

  // Bottom titles (months)
}
