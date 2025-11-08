import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:ui_challenge/features/home/models/first_chart_data.dart';
import 'package:ui_challenge/features/home/models/third_chart_data.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/helper/is_dark.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/helper/linear_data.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/helper/title_data.dart';

class LineChartItem extends StatelessWidget {
  const LineChartItem({
    super.key,
    required this.gradientColor,
    this.isCurved = false, required this.constrains,
  });

  final Gradient gradientColor;
  final bool isCurved;
  final BoxConstraints constrains;

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        backgroundColor: isDarkMode(context) ? Color(0xFF222222) : Colors.white,
        lineBarsData: [
          LineChartBarData(
            isCurved: isCurved,
            gradient: gradientColor,
            spots: spots(ThirdChartData.lineChartData),
          ),
        ],

        titlesData: buildTitlesData(FirstChartData.monthLabels, constrains),

        maxY: 140,
        minX: 0,
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
      ),
    );
  }
}
