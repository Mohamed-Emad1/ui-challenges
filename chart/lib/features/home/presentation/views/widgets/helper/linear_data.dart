import 'package:fl_chart/fl_chart.dart';

List<FlSpot> spots(List lineChartData) {
  return List.generate(
    lineChartData.length,
    (index) => FlSpot(index.toDouble(), lineChartData[index]),
  );
}
