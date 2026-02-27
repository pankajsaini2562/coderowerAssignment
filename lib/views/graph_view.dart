import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class GraphView extends StatelessWidget {
  GraphView({super.key});

  final List<double> steps = [3000, 5000, 7000, 4000, 8000, 6500, 9000];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("7-Day Steps Graph")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: LineChart(
          LineChartData(
            gridData: FlGridData(show: true),
            titlesData: FlTitlesData(show: true),
            borderData: FlBorderData(show: true),
            lineBarsData: [
              LineChartBarData(
                isCurved: true,
                barWidth: 4,
                spots: List.generate(
                  steps.length,
                  (index) => FlSpot(index.toDouble(), steps[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
