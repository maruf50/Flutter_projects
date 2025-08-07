import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PieChartWidget extends StatefulWidget {
  const PieChartWidget({super.key});

  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends State<PieChartWidget> {
  double right = 20;
  double wrong = 50;
  double hinted = 30;

  @override
  Widget build(BuildContext context) {
    double bW = 5;
    Color brcl = const Color.fromARGB(255, 54, 54, 54);

    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(
            value: right,
            title: 'Correct',
            color: Colors.greenAccent,
            borderSide: BorderSide(color: brcl, width: bW),
          ),
          PieChartSectionData(
            value: wrong,
            title: 'Wrong',
            color: Colors.redAccent,
            borderSide: BorderSide(color: brcl, width: bW),
          ),
          PieChartSectionData(
            value: hinted,
            title: 'Hinted',
            color: Colors.yellowAccent,
            borderSide: BorderSide(color: brcl, width: bW),
          ),
        ],
        sectionsSpace: 1,
        centerSpaceRadius: 50,
      ),
      swapAnimationDuration: Duration(seconds: 1),
      swapAnimationCurve: Curves.easeInOut,
    );
  }
}
