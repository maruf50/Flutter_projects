import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class LineChartWidget extends StatelessWidget {
  const LineChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: [
              FlSpot(1, 30),
              FlSpot(2, 60),
              FlSpot(3, 20),
              FlSpot(4, 25),
              FlSpot(5, 3),
            ],
            isCurved: false,
            color: const Color.fromARGB(255, 255, 255, 255),
            belowBarData: BarAreaData(show: false),
          ),
        ],
      ),
    );
  }
}
