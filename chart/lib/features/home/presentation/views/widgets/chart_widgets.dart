import 'package:flutter/material.dart';
import 'package:ui_challenge/core/utils/colors.dart';
import 'package:ui_challenge/features/home/models/first_chart_data.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/chart_item.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/helper/resposive_helper.dart';
import 'package:ui_challenge/features/home/presentation/views/widgets/line_chart.dart';

class ChartWidgets extends StatelessWidget {
  const ChartWidgets({super.key, required this.constrains});

  final BoxConstraints constrains;

  @override
  Widget build(BuildContext context) {
    ResponsiveHelper responsive = ResponsiveHelper(constrains);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
      child: CustomScrollView(
        slivers: [
          SliverGrid.count(
            crossAxisCount:
                (constrains.maxWidth < 600 || constrains.maxWidth < 1024)
                ? 1
                : 2,
            childAspectRatio: responsive.chartAspectRatio,
            crossAxisSpacing: 11,
            mainAxisSpacing: 11,
            children: [
              ChartItem(
                gradientColor: GradientColors.firstChart,
                monthLabels: FirstChartData.monthLabels,
                monthlyData: FirstChartData.monthlyData,
                constrains: constrains,
              ),
              ChartItem(
                gradientColor: GradientColors.secondChart,
                monthLabels: FirstChartData.monthLabels,
                monthlyData: FirstChartData.monthlyData,
                constrains: constrains,
                barWidth: 3,
              ),
              LineChartItem(
                gradientColor: GradientColors.thirdChart,
                constrains: constrains,
              ),

              LineChartItem(
                constrains: constrains,
                gradientColor: GradientColors.fourthChart,
                isCurved: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
