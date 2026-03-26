import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/utils/enums.dart';
import '../../../core/utils/time_buckets.dart';
import '../../../domain/models/fluid_event.dart';

const _orderedTypes = <_BucketType>[
  _BucketType.intake,
  _BucketType.urineFoley,
  _BucketType.drains,
  _BucketType.bloodLoss,
  _BucketType.otherOutput,
];

class VolumeChangeBreakdownCard extends StatelessWidget {
  final List<FluidEvent> events;
  final DateTime now;
  final DateTime startTime;

  const VolumeChangeBreakdownCard({
    super.key,
    required this.events,
    required this.now,
    required this.startTime,
  });

  List<_HourlyBucket> _hourlyBuckets() {
    final buckets = buildHourlyBuckets(startTime, now);
    final hourly = [
      for (final bucket in buckets)
        _HourlyBucket(
          hourIndex: bucket.hourIndex,
          totalsByType: {
            for (final type in _orderedTypes) type: 0,
          },
        ),
    ];

    for (final event in events) {
      if (event.timestamp.isBefore(startTime) || event.timestamp.isAfter(now)) {
        continue;
      }

      final type = _bucketTypeForEvent(event);
      if (type == null) continue;

      final hourIndex = event.timestamp.difference(startTime).inHours;
      if (hourIndex < 0 || hourIndex >= hourly.length) continue;

      final bucket = hourly[hourIndex];
      bucket.totalsByType[type] = bucket.amountFor(type) + event.amountMl;
    }

    return hourly;
  }

  List<_HourPair> _comparisonPairs(List<_HourlyBucket> hourlyBuckets) {
    final pairs = <_HourPair>[];
    for (int i = 1; i < hourlyBuckets.length; i++) {
      pairs.add(
        _HourPair(
          previous: hourlyBuckets[i - 1],
          current: hourlyBuckets[i],
        ),
      );
    }
    return pairs;
  }

  _BucketType? _bucketTypeForEvent(FluidEvent event) {
    if (event.type == EventType.intake) {
      return _BucketType.intake;
    }
    if (event.type == EventType.bloodLoss) {
      return _BucketType.bloodLoss;
    }
    if (event.type == EventType.output) {
      if (event.outputCategory == OutputCategory.urine) {
        return _BucketType.urineFoley;
      }
      if (event.outputCategory == OutputCategory.drain) {
        return _BucketType.drains;
      }
      return _BucketType.otherOutput;
    }
    return null;
  }

  double _yStep(double rawMax) {
    if (rawMax <= 500) return 100;
    if (rawMax <= 1500) return 250;
    return 500;
  }

  double _niceMaxY(double rawMax) {
    final step = _yStep(rawMax);
    return (rawMax / step).ceil() * step;
  }

  double _rodWidth(int hourCount) {
    if (hourCount <= 3) return 12;
    if (hourCount <= 6) return 9;
    if (hourCount <= 10) return 7;
    return 5;
  }

  double _barsSpace(int hourCount) {
    if (hourCount <= 4) return 4;
    if (hourCount <= 8) return 2;
    return 1;
  }

  double _minChartWidth(int hourCount) {
    final groupWidth =
        (hourCount * (_rodWidth(hourCount) + _barsSpace(hourCount))) + 28;
    return (_orderedTypes.length * groupWidth) + 48;
  }

  String _hourLabel(int hourIndex, String Function(String) t) {
    return '${t('hour')} $hourIndex';
  }

  String _comparisonLabel(
    int previousHourIndex,
    int currentHourIndex,
    String Function(String) t,
  ) {
    return '${_hourLabel(previousHourIndex, t)} -> ${_hourLabel(currentHourIndex, t)}';
  }

  Color _hourColor(int hourIndex) {
    const palette = <Color>[
      Color(0xFF0E7490),
      Color(0xFFD97706),
      Color(0xFF16A34A),
      Color(0xFFDC2626),
      Color(0xFF7C3AED),
      Color(0xFF0891B2),
      Color(0xFFEA580C),
      Color(0xFF65A30D),
      Color(0xFFDB2777),
      Color(0xFF4F46E5),
    ];

    if (hourIndex < palette.length) {
      return palette[hourIndex];
    }

    final hue = ((hourIndex * 37) % 360).toDouble();
    return HSLColor.fromAHSL(1, hue, 0.68, 0.46).toColor();
  }

  String _bucketLabel(_BucketType type, String Function(String) t) {
    switch (type) {
      case _BucketType.intake:
        return t('intake');
      case _BucketType.urineFoley:
        return t('urine_foley');
      case _BucketType.drains:
        return t('drains');
      case _BucketType.bloodLoss:
        return t('blood_loss');
      case _BucketType.otherOutput:
        return t('other_output');
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = L10n.langFromLocale(Localizations.localeOf(context));
    String t(String k) => L10n.tr(context, k, lang);

    final hourlyBuckets = _hourlyBuckets();
    final comparisons = _comparisonPairs(hourlyBuckets);
    final hourCount = hourlyBuckets.length;
    final rodWidth = _rodWidth(hourCount);
    final barsSpace = _barsSpace(hourCount);
    final chartWidth = math
        .max(
          MediaQuery.sizeOf(context).width - 48,
          _minChartWidth(hourCount),
        )
        .toDouble();

    final rawMaxY = hourlyBuckets
            .expand(
              (bucket) => _orderedTypes
                  .map((type) => bucket.amountFor(type).toDouble()),
            )
            .fold<double>(100, (m, v) => v > m ? v : m) *
        1.25;
    final yInterval = _yStep(rawMaxY);
    final maxY = _niceMaxY(rawMaxY);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t('hourly_change_by_category'),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                for (final bucket in hourlyBuckets)
                  _LegendDot(
                    color: _hourColor(bucket.hourIndex),
                    label: _hourLabel(bucket.hourIndex, t),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: chartWidth,
                height: 230,
                child: BarChart(
                  BarChartData(
                    minY: 0,
                    maxY: maxY,
                    alignment: BarChartAlignment.spaceAround,
                    gridData: const FlGridData(show: true),
                    borderData: FlBorderData(show: true),
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      leftTitles: AxisTitles(
                        axisNameWidget: const Text('mL'),
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 50,
                          interval: yInterval,
                          maxIncluded: false,
                          getTitlesWidget: (value, meta) {
                            return Text(value.round().toString());
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final i = value.toInt();
                            if (i < 0 || i >= _orderedTypes.length) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                _bucketLabel(_orderedTypes[i], t),
                                style: const TextStyle(fontSize: 11),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    barGroups: [
                      for (int i = 0; i < _orderedTypes.length; i++)
                        BarChartGroupData(
                          x: i,
                          barsSpace: barsSpace,
                          barRods: [
                            for (final bucket in hourlyBuckets)
                              BarChartRodData(
                                toY: bucket
                                    .amountFor(_orderedTypes[i])
                                    .toDouble(),
                                width: rodWidth,
                                color: _hourColor(bucket.hourIndex),
                                borderRadius: BorderRadius.circular(3),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (comparisons.isEmpty)
              Text(
                t('hourly_change_comparison_pending'),
                style: Theme.of(context).textTheme.bodySmall,
              )
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowHeight: 40,
                  columns: [
                    DataColumn(label: Text(t('category'))),
                    for (final pair in comparisons)
                      DataColumn(
                        label: Text(
                          _comparisonLabel(
                            pair.previous.hourIndex,
                            pair.current.hourIndex,
                            t,
                          ),
                        ),
                      ),
                  ],
                  rows: [
                    for (final type in _orderedTypes)
                      DataRow(
                        cells: [
                          DataCell(Text(_bucketLabel(type, t))),
                          for (final pair in comparisons)
                            DataCell(
                              Text(
                                _relativeLabel(
                                  pair.previous.amountFor(type),
                                  pair.current.amountFor(type),
                                  t,
                                ),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _relativeLabel(
    int previous,
    int current,
    String Function(String) t,
  ) {
    final delta = current - previous;
    if (previous == 0) {
      if (current == 0) return '0%';
      return t('new_value');
    }
    final pct = ((delta / previous) * 100).round();
    return '${pct >= 0 ? '+' : ''}$pct%';
  }
}

enum _BucketType {
  intake,
  urineFoley,
  drains,
  bloodLoss,
  otherOutput,
}

class _HourlyBucket {
  final int hourIndex;
  final Map<_BucketType, int> totalsByType;

  _HourlyBucket({
    required this.hourIndex,
    required this.totalsByType,
  });

  int amountFor(_BucketType type) {
    return totalsByType[type] ?? 0;
  }
}

class _HourPair {
  final _HourlyBucket previous;
  final _HourlyBucket current;

  const _HourPair({
    required this.previous,
    required this.current,
  });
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
