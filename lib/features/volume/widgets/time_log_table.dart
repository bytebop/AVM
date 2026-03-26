import 'package:flutter/material.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/utils/enums.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/fixed_header_table.dart';
import '../../../domain/models/fluid_event.dart';

class TimeLogTableCard extends StatelessWidget {
  final DateTime baselineTime;
  final int baselineUrineMl;
  final int baselineBloodLossMl;
  final Map<String, int> baselineDrains;
  final List<FluidEvent> events;

  const TimeLogTableCard({
    super.key,
    required this.baselineTime,
    required this.baselineUrineMl,
    required this.baselineBloodLossMl,
    required this.baselineDrains,
    required this.events,
  });

  List<_RawLog> _rawLogs(String Function(String) t) {
    final logs = <_RawLog>[];

    if (baselineUrineMl > 0) {
      logs.add(
        _RawLog(
          time: baselineTime,
          type: t('baseline'),
          category: t('foley_catheter_urine'),
          signedAmountMl: -baselineUrineMl,
          kind: _RawKind.baselineUrine,
        ),
      );
    }

    if (baselineBloodLossMl > 0) {
      logs.add(
        _RawLog(
          time: baselineTime,
          type: t('baseline'),
          category: t('blood_loss_baseline'),
          signedAmountMl: -baselineBloodLossMl,
          kind: _RawKind.baselineBloodLoss,
        ),
      );
    }

    for (final drain in baselineDrains.entries) {
      if (drain.value <= 0) continue;
      logs.add(
        _RawLog(
          time: baselineTime,
          type: t('baseline'),
          category: '${t('drain')} ${drain.key}',
          signedAmountMl: -drain.value,
          kind: _RawKind.baselineDrain,
        ),
      );
    }

    for (final e in events) {
      switch (e.type) {
        case EventType.intake:
          logs.add(
            _RawLog(
              time: e.timestamp,
              type: t('intake'),
              category: _intakeCategoryLabel(e.intakeCategory, t),
              signedAmountMl: e.amountMl,
              kind: _RawKind.intake,
              intakeCategory: e.intakeCategory,
            ),
          );
          break;
        case EventType.output:
          if (e.outputCategory == OutputCategory.urine) {
            logs.add(
              _RawLog(
                time: e.timestamp,
                type: t('output'),
                category: t('urine_foley'),
                signedAmountMl: -e.amountMl,
                kind: _RawKind.outputUrine,
              ),
            );
          } else if (e.outputCategory == OutputCategory.drain) {
            final label = (e.drainId == null || e.drainId!.trim().isEmpty)
                ? t('drain')
                : '${t('drain')} ${e.drainId}';
            logs.add(
              _RawLog(
                time: e.timestamp,
                type: t('output'),
                category: label,
                signedAmountMl: -e.amountMl,
                kind: _RawKind.outputDrain,
              ),
            );
          } else {
            logs.add(
              _RawLog(
                time: e.timestamp,
                type: t('output'),
                category: _outputCategoryLabel(e.outputCategory, t),
                signedAmountMl: -e.amountMl,
                kind: _RawKind.outputOther,
              ),
            );
          }
          break;
        case EventType.bloodLoss:
          logs.add(
            _RawLog(
              time: e.timestamp,
              type: t('blood_loss'),
              category: _bloodMethodLabel(e.bloodLossMethod, t),
              signedAmountMl: -e.amountMl,
              kind: _RawKind.bloodLoss,
            ),
          );
          break;
        case EventType.note:
          break;
      }
    }

    logs.sort((a, b) {
      final cmp = a.time.compareTo(b.time);
      if (cmp != 0) return cmp;
      if (_isBaseline(a.kind) && !_isBaseline(b.kind)) return -1;
      if (!_isBaseline(a.kind) && _isBaseline(b.kind)) return 1;
      return 0;
    });
    return logs;
  }

  bool _isBaseline(_RawKind kind) {
    return kind == _RawKind.baselineUrine ||
        kind == _RawKind.baselineBloodLoss ||
        kind == _RawKind.baselineDrain;
  }

  List<IntakeCategory> _intakeColumns(List<_RawLog> raw) {
    final used = raw
        .where((r) => r.kind == _RawKind.intake && r.intakeCategory != null)
        .map((r) => r.intakeCategory!)
        .toSet();
    used.add(IntakeCategory.crystalloid);

    const order = <IntakeCategory>[
      IntakeCategory.crystalloid,
      IntakeCategory.colloid,
      IntakeCategory.bloodProduct,
      IntakeCategory.medication,
      IntakeCategory.other,
      IntakeCategory.unspecified,
    ];

    return order.where(used.contains).toList();
  }

  List<_LogRow> _rows(List<_RawLog> raw, List<IntakeCategory> intakeCols) {
    int runningNet = 0;
    int urineCum = 0;
    int bloodLossCum = 0;
    int drainsCum = 0;
    final intakeCum = <IntakeCategory, int>{
      for (final c in intakeCols) c: 0,
    };

    final rows = <_LogRow>[];
    for (final r in raw) {
      switch (r.kind) {
        case _RawKind.baselineUrine:
        case _RawKind.outputUrine:
          urineCum += r.signedAmountMl.abs();
          break;
        case _RawKind.baselineBloodLoss:
        case _RawKind.bloodLoss:
          bloodLossCum += r.signedAmountMl.abs();
          break;
        case _RawKind.baselineDrain:
        case _RawKind.outputDrain:
          drainsCum += r.signedAmountMl.abs();
          break;
        case _RawKind.intake:
          final cat = r.intakeCategory;
          if (cat != null) {
            intakeCum[cat] = (intakeCum[cat] ?? 0) + r.signedAmountMl;
          }
          break;
        case _RawKind.outputOther:
          break;
      }

      runningNet += r.signedAmountMl;

      rows.add(
        _LogRow(
          time: r.time,
          type: r.type,
          category: r.category,
          signedAmountMl: r.signedAmountMl,
          urineCumMl: urineCum,
          bloodLossCumMl: bloodLossCum,
          drainsCumMl: drainsCum,
          intakeCumMlByCategory: Map<IntakeCategory, int>.from(intakeCum),
          runningNetMl: runningNet,
        ),
      );
    }

    return rows;
  }

  String _signedMl(int value) {
    final abs = value.abs();
    if (value >= 0) return '+${Fmt.ml(abs)}';
    return '-${Fmt.ml(abs)}';
  }

  String _intakeColLabel(IntakeCategory c, String Function(String) t) {
    return '${_intakeCategoryLabel(c, t)} ${t('cumulative_short')}';
  }

  String _intakeCategoryLabel(IntakeCategory c, String Function(String) t) {
    switch (c) {
      case IntakeCategory.crystalloid:
        return t('intake_cat_crystalloid');
      case IntakeCategory.colloid:
        return t('intake_cat_colloid');
      case IntakeCategory.bloodProduct:
        return t('intake_cat_blood_product');
      case IntakeCategory.medication:
        return t('intake_cat_medication');
      case IntakeCategory.other:
        return t('intake_cat_other');
      case IntakeCategory.unspecified:
        return t('intake_cat_unspecified');
    }
  }

  String _outputCategoryLabel(OutputCategory c, String Function(String) t) {
    switch (c) {
      case OutputCategory.urine:
        return t('urine_foley');
      case OutputCategory.drain:
        return t('drain');
      case OutputCategory.gastric:
        return t('output_cat_gastric');
      case OutputCategory.other:
        return t('other_output');
      case OutputCategory.unspecified:
        return t('output_cat_unspecified');
    }
  }

  String _bloodMethodLabel(BloodLossMethod m, String Function(String) t) {
    switch (m) {
      case BloodLossMethod.unspecified:
        return t('blood_method_unspecified');
      case BloodLossMethod.measured:
        return t('blood_method_measured');
      case BloodLossMethod.estimated:
        return t('blood_method_estimated');
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = L10n.langFromLocale(Localizations.localeOf(context));
    String t(String k) => L10n.tr(context, k, lang);

    final raw = _rawLogs(t);
    final intakeCols = _intakeColumns(raw);
    final rows = _rows(raw, intakeCols);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t('time_log'), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            FixedHeaderTable(
              columns: [
                FixedHeaderColumn(
                  label: t('time'),
                  width: 100,
                  alignRight: false,
                ),
                FixedHeaderColumn(
                  label: t('type'),
                  width: 110,
                  alignRight: false,
                ),
                FixedHeaderColumn(
                  label: t('category'),
                  width: 190,
                  alignRight: false,
                ),
                FixedHeaderColumn(label: t('amount'), width: 120),
                FixedHeaderColumn(label: t('urine_cum'), width: 130),
                FixedHeaderColumn(label: t('blood_loss_cum'), width: 150),
                FixedHeaderColumn(label: t('drains_cum'), width: 130),
                ...intakeCols.map(
                  (c) => FixedHeaderColumn(
                    label: _intakeColLabel(c, t),
                    width: 160,
                  ),
                ),
                FixedHeaderColumn(label: t('running_total'), width: 140),
              ],
              rows: [
                for (final row in rows)
                  [
                    Fmt.hm(row.time),
                    row.type,
                    row.category,
                    _signedMl(row.signedAmountMl),
                    Fmt.ml(row.urineCumMl),
                    Fmt.ml(row.bloodLossCumMl),
                    Fmt.ml(row.drainsCumMl),
                    ...intakeCols.map(
                      (c) => Fmt.ml(row.intakeCumMlByCategory[c] ?? 0),
                    ),
                    _signedMl(row.runningNetMl),
                  ],
              ],
              maxBodyHeight: 320,
              bodyKey: const ValueKey('time_log_vertical_scroll'),
            ),
          ],
        ),
      ),
    );
  }
}

enum _RawKind {
  baselineUrine,
  baselineBloodLoss,
  baselineDrain,
  intake,
  outputUrine,
  outputDrain,
  outputOther,
  bloodLoss,
}

class _RawLog {
  final DateTime time;
  final String type;
  final String category;
  final int signedAmountMl;
  final _RawKind kind;
  final IntakeCategory? intakeCategory;

  const _RawLog({
    required this.time,
    required this.type,
    required this.category,
    required this.signedAmountMl,
    required this.kind,
    this.intakeCategory,
  });
}

class _LogRow {
  final DateTime time;
  final String type;
  final String category;
  final int signedAmountMl;
  final int urineCumMl;
  final int bloodLossCumMl;
  final int drainsCumMl;
  final Map<IntakeCategory, int> intakeCumMlByCategory;
  final int runningNetMl;

  const _LogRow({
    required this.time,
    required this.type,
    required this.category,
    required this.signedAmountMl,
    required this.urineCumMl,
    required this.bloodLossCumMl,
    required this.drainsCumMl,
    required this.intakeCumMlByCategory,
    required this.runningNetMl,
  });
}
