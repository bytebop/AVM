import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/i18n/l10n.dart';
import '../../../domain/calculations/derive_chart.dart';
import '../../../domain/models/case_model.dart';
import '../../../domain/models/fluid_event.dart';

class CumulativeChartCard extends StatelessWidget {
  final String title;
  final CaseModel caseModel;
  final List<FluidEvent> events;
  final DateTime now;
  final double calcWeightKg;

  const CumulativeChartCard({
    super.key,
    required this.title,
    required this.caseModel,
    required this.events,
    required this.now,
    required this.calcWeightKg,
  });

  List<FlSpot> _toSpots(List<SeriesPoint> points) =>
      points.map((point) => FlSpot(point.tHours, point.value)).toList();

  double _maxY(List<FlSpot> a, List<FlSpot> b) {
    final values = [
      ...a.map((e) => e.y),
      ...b.map((e) => e.y),
      100.0,
    ];
    return values.reduce((x, y) => x > y ? x : y) * 1.15;
  }

  double _yStep(double rawMax) {
    if (rawMax <= 500) return 100;
    if (rawMax <= 2000) return 250;
    return 500;
  }

  double _niceMaxY(double rawMax) {
    final step = _yStep(rawMax);
    return (rawMax / step).ceil() * step;
  }

  double _maxX(List<FlSpot> a, List<FlSpot> b) {
    final values = [
      ...a.map((e) => e.x),
      ...b.map((e) => e.x),
      1.0,
    ];
    return values.reduce((x, y) => x > y ? x : y);
  }

  @override
  Widget build(BuildContext context) {
    final lang = L10n.langFromLocale(Localizations.localeOf(context));
    String t(String k) => L10n.tr(context, k, lang);

    final series = deriveCumulativeSeries(
      c: caseModel,
      events: events,
      now: now,
      calcWeightKg: calcWeightKg,
    );
    final intakeSpots = _toSpots(series.actualIntake);
    final targetSpots = _toSpots(series.targetTotal);
    const intakeColor = Color(0xFF0B7285);
    const targetColor = Color(0xFFD97706);

    final maxX = _maxX(intakeSpots, targetSpots);
    final rawMaxY = _maxY(intakeSpots, targetSpots);
    final yInterval = _yStep(rawMaxY);
    final maxY = _niceMaxY(rawMaxY);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                _LegendDot(color: intakeColor, label: t('actual_intake')),
                _LegendDot(color: targetColor, label: t('target_total')),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: maxX,
                  minY: 0,
                  maxY: maxY,
                  gridData: const FlGridData(show: true),
                  borderData: FlBorderData(show: true),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      axisNameWidget: Text(t('hours_short')),
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        interval: maxX <= 2
                            ? 0.5
                            : maxX <= 6
                                ? 1
                                : 2,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      axisNameWidget: const Text('mL'),
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 48,
                        interval: yInterval,
                        maxIncluded: false,
                        getTitlesWidget: (value, meta) {
                          return Text(value.round().toString());
                        },
                      ),
                    ),
                  ),
                  lineTouchData: const LineTouchData(enabled: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: intakeSpots,
                      isCurved: false,
                      barWidth: 3,
                      color: intakeColor,
                      dotData: const FlDotData(show: false),
                    ),
                    LineChartBarData(
                      spots: targetSpots,
                      isCurved: false,
                      barWidth: 2,
                      color: targetColor,
                      dashArray: [6, 4],
                      dotData: const FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
