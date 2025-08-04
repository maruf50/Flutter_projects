import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PieChartWidget extends StatefulWidget {
  const PieChartWidget({super.key});

  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends State<PieChartWidget> {
  @override
  Widget build(BuildContext context) {
    double bW = 5;
    Color brcl = const Color.fromARGB(255, 203, 239, 255);

    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(
            value: 60,
            title: 'Correct',
            color: Colors.greenAccent,
            borderSide: BorderSide(color: brcl, width: bW),
          ),
          PieChartSectionData(
            value: 10,
            title: 'Wrong',
            color: Colors.redAccent,
            borderSide: BorderSide(color: brcl, width: bW),
          ),
          PieChartSectionData(
            value: 30,
            title: 'Hinted',
            color: Colors.yellowAccent,
            borderSide: BorderSide(color: brcl, width: bW),
          ),
        ],
        sectionsSpace: 2,
        centerSpaceRadius: 50,
      ),
      swapAnimationDuration: Duration(seconds: 2),
      swapAnimationCurve: Curves.easeInOut,
    );
  }
}
