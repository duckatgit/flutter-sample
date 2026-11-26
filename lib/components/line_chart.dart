import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../model/chart_point.dart';

class LineChartWidget extends StatelessWidget {
  final List<ChartPoint> points;

  const LineChartWidget({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: points.map((e) => FlSpot(e.x, e.y)).toList(),
            isCurved: true,
            color: Colors.blue,
            barWidth: 6,

            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  Colors.blue.withValues(alpha: 0.4),
                  Colors.blue.withValues(alpha: 0.05),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),

            dotData: FlDotData(show: false),
          )
        ],
      ),
    );
  }
}
