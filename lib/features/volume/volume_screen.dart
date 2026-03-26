import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/i18n/l10n.dart';
import '../../state/providers.dart';

import '../../core/utils/enums.dart';
import '../../core/utils/format.dart';
import '../../core/widgets/big_number_tile.dart';

import '../../domain/models/fluid_event.dart';
import '../../domain/models/case_model.dart';
import '../../domain/models/derived/totals.dart';
import '../../domain/models/derived/hourly_row.dart';

import '../../domain/calculations/body_weight.dart';
import '../../domain/calculations/maintenance.dart';
import '../../domain/calculations/derive_totals.dart';
import '../../domain/calculations/derive_hourly.dart';

import 'widgets/hourly_table.dart' as table;
import 'widgets/cumulative_chart.dart' as chart;
import 'widgets/time_log_table.dart' as time_log;
import 'widgets/volume_change_chart.dart' as change_chart;

class VolumeScreen extends ConsumerStatefulWidget {
  const VolumeScreen({super.key});

  @override
  ConsumerState<VolumeScreen> createState() => _VolumeScreenState();
}

class _VolumeScreenState extends ConsumerState<VolumeScreen> {
  int subTabIndex = 0;

  IntakeCategory intakeCat = IntakeCategory.crystalloid;
  OutputCategory outputCat = OutputCategory.urine;
  BloodLossMethod blMethod = BloodLossMethod.estimated;
  String? selectedDrainId;

  final customIntakeCtrl = TextEditingController(text: '100');
  final customOutputCtrl = TextEditingController(text: '100');
  final customDrainCtrl = TextEditingController(text: '50');
  final customBloodLossCtrl = TextEditingController(text: '100');

  @override
  void dispose() {
    customIntakeCtrl.dispose();
    customOutputCtrl.dispose();
    customDrainCtrl.dispose();
    customBloodLossCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final now = ref.watch(tickerProvider);
    final caseAsync = ref.watch(activeCaseStreamProvider);
    final eventsAsync = ref.watch(eventsProvider);

    return Scaffold(
      body: caseAsync.when(
        data: (caseModelOrNull) {
          if (caseModelOrNull == null) {
            return Center(child: Text(t('no_active_case')));
          }

          final c = caseModelOrNull;

          return eventsAsync.when(
            data: (eventsAny) {
              final events = eventsAny.cast<FluidEvent>();

              final ibw = idealBodyWeightKg(
                heightCm: c.patient.heightCm,
                sex: c.patient.sex,
              );

              final calcW = calculationWeightKg(
                actual: c.patient.weightKg,
                ideal: ibw,
                mode: c.patient.calcWeightMode,
              );

              final totals = deriveTotals(
                c: c,
                events: events,
                now: now,
                calcWeightKg: calcW,
              );

              final hourly = deriveHourlyRows(
                c: c,
                events: events,
                now: now,
                calcWeightKg: calcW,
              );

              final maintenanceMlH =
                  c.settings.maintenanceMode == MaintenanceMode.custom
                      ? c.settings.customMaintenanceMlPerH
                      : maintenance421MlPerHour(calcW);

              return Column(
                children: [
                  _subTabs(context, t),
                  Expanded(
                    child: IndexedStack(
                      index: subTabIndex,
                      children: [
                        _overviewTab(
                          context: context,
                          t: t,
                          c: c,
                          events: events,
                          now: now,
                          totals: totals,
                          hourly: hourly,
                          maintenanceMlH: maintenanceMlH,
                          calcWeightKg: calcW,
                        ),
                        _furtherChangesTab(context, t, c.id, c),
                      ],
                    ),
                  ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error loading events: $e')),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _subTabs(BuildContext context, String Function(String) t) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      child: Row(
        children: [
          Expanded(
            child: FilledButton(
              onPressed: () => setState(() => subTabIndex = 0),
              style: FilledButton.styleFrom(
                backgroundColor:
                    subTabIndex == 0 ? cs.primaryContainer : cs.surface,
                foregroundColor:
                    subTabIndex == 0 ? cs.onPrimaryContainer : cs.onSurface,
                side: BorderSide(
                  color: subTabIndex == 0 ? cs.primary : cs.outline,
                  width: subTabIndex == 0 ? 1.4 : 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(t('volume_subtab_overview')),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FilledButton(
              onPressed: () => setState(() => subTabIndex = 1),
              style: FilledButton.styleFrom(
                backgroundColor:
                    subTabIndex == 1 ? cs.primaryContainer : cs.surface,
                foregroundColor:
                    subTabIndex == 1 ? cs.onPrimaryContainer : cs.onSurface,
                side: BorderSide(
                  color: subTabIndex == 1 ? cs.primary : cs.outline,
                  width: subTabIndex == 1 ? 1.4 : 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(t('volume_subtab_further_changes')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _overviewTab({
    required BuildContext context,
    required String Function(String) t,
    required CaseModel c,
    required List<FluidEvent> events,
    required DateTime now,
    required Totals totals,
    required List<HourlyRow> hourly,
    required double maintenanceMlH,
    required double calcWeightKg,
  }) {
    final targetStr = Fmt.ml(totals.targetTotalMl);
    final actualStr = Fmt.ml(totals.actualTotalMl);
    final deltaStr =
        '${totals.deltaMl >= 0 ? '+' : ''}${Fmt.ml(totals.deltaMl)}';

    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: BigNumberTile(
                      label: t('target_total'),
                      value: targetStr,
                      icon: Icons.flag_outlined,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: BigNumberTile(
                      label: t('actual_intake'),
                      value: actualStr,
                      icon: Icons.water_drop_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              BigNumberTile(
                label: t('delta_actual_minus_target'),
                value: deltaStr,
                icon: Icons.swap_vert,
                valueColor: totals.deltaMl >= 0 ? Colors.green : Colors.red,
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${t('elapsed')}: ${totals.hoursElapsed.toStringAsFixed(2)} ${t('hours_short')} | '
                  '${t('auto_maintenance')}: ${Fmt.mlph(maintenanceMlH)} | '
                  '${t('surgical_need_mode')}: ${c.settings.surgicalNeedMlKgH().toStringAsFixed(2)} mL/kg/h | '
                  '${t('blood_replacement')}: ${c.settings.bloodReplacementRatio().label()} | '
                  '${t('diuresis_replacement')}: ${c.settings.diuresisRatio().label()}',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ],
          ),
        ),
        chart.CumulativeChartCard(
          title: t('cumulative_balance'),
          caseModel: c,
          events: events,
          now: now,
          calcWeightKg: calcWeightKg,
        ),
        change_chart.VolumeChangeBreakdownCard(
          events: events,
          now: now,
          startTime: c.effectiveStartTime,
        ),
        table.HourlyTableCard(
          maintenanceHeader: c.settings.maintenanceHeader(maintenanceMlH),
          surgicalHeader:
              c.settings.surgicalHeader(c.settings.surgicalNeedMlKgH()),
          bloodHeader: c.settings.bloodHeader(),
          diuresisHeader: c.settings.diuresisHeader(),
          rows: hourly,
          baselineTime: c.effectiveStartTime,
          baselineUrineMl: c.baseline.urineStartMl,
          baselineBloodLossMl: c.baseline.bloodLossStartMl,
          baselineDrains: c.baseline.drainsStartMlById,
          events: events,
        ),
        time_log.TimeLogTableCard(
          baselineTime: c.effectiveStartTime,
          baselineUrineMl: c.baseline.urineStartMl,
          baselineBloodLossMl: c.baseline.bloodLossStartMl,
          baselineDrains: c.baseline.drainsStartMlById,
          events: events,
        ),
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _furtherChangesTab(
    BuildContext context,
    String Function(String) t,
    int caseId,
    CaseModel c,
  ) {
    return ListView(
      children: [
        _panelIntake(context, t, caseId),
        _panelOutput(context, t, caseId),
        _panelDrains(context, t, caseId, c.baseline.drainsStartMlById),
        _panelBloodLoss(context, t, caseId),
        const SizedBox(height: 14),
      ],
    );
  }

  Widget _panelIntake(
    BuildContext context,
    String Function(String) t,
    int caseId,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t('intake'), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            DropdownButtonFormField<IntakeCategory>(
              initialValue: intakeCat,
              items: IntakeCategory.values
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text(_intakeCategoryLabel(c, t)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => intakeCat = v ?? intakeCat),
              decoration: InputDecoration(labelText: t('category')),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _quickBtn(context, '+50', () => _addIntake(caseId, 50)),
                _quickBtn(context, '+100', () => _addIntake(caseId, 100)),
                _quickBtn(context, '+250', () => _addIntake(caseId, 250)),
                _quickBtn(context, '+500', () => _addIntake(caseId, 500)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: customIntakeCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: false),
                    decoration: InputDecoration(
                      labelText: t('custom'),
                      suffixText: 'mL',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final parsed = _parsePositiveInt(customIntakeCtrl.text);
                    if (parsed == null) {
                      _showInputError(context, t);
                      return;
                    }
                    _addIntake(caseId, parsed);
                    customIntakeCtrl.clear();
                  },
                  child: Text(t('add')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _panelOutput(
    BuildContext context,
    String Function(String) t,
    int caseId,
  ) {
    final outputOptions =
        OutputCategory.values.where((c) => c != OutputCategory.drain).toList();
    final effectiveOutputCat =
        outputOptions.contains(outputCat) ? outputCat : OutputCategory.urine;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t('output'), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            DropdownButtonFormField<OutputCategory>(
              initialValue: effectiveOutputCat,
              items: outputOptions
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text(_outputCategoryLabel(c, t)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => outputCat = v ?? outputCat),
              decoration: InputDecoration(labelText: t('category')),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _quickBtn(
                  context,
                  '+50',
                  () => _addOutput(caseId, 50, effectiveOutputCat),
                ),
                _quickBtn(
                  context,
                  '+100',
                  () => _addOutput(caseId, 100, effectiveOutputCat),
                ),
                _quickBtn(
                  context,
                  '+200',
                  () => _addOutput(caseId, 200, effectiveOutputCat),
                ),
                _quickBtn(
                  context,
                  '+500',
                  () => _addOutput(caseId, 500, effectiveOutputCat),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: customOutputCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: false),
                    decoration: InputDecoration(
                      labelText: t('custom'),
                      suffixText: 'mL',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final parsed = _parsePositiveInt(customOutputCtrl.text);
                    if (parsed == null) {
                      _showInputError(context, t);
                      return;
                    }
                    _addOutput(caseId, parsed, effectiveOutputCat);
                    customOutputCtrl.clear();
                  },
                  child: Text(t('add')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _panelDrains(
    BuildContext context,
    String Function(String) t,
    int caseId,
    Map<String, int> baselineDrains,
  ) {
    final drains = baselineDrains.entries
        .where((e) => e.key.trim().isNotEmpty)
        .toList()
      ..sort((a, b) => a.key.toLowerCase().compareTo(b.key.toLowerCase()));

    if (drains.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t('drains'), style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(
                t('no_baseline_drains'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      );
    }

    final defaultDrainId = drains.first.key;
    final activeDrainId =
        (selectedDrainId != null && drains.any((d) => d.key == selectedDrainId))
            ? selectedDrainId!
            : defaultDrainId;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t('drains'), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: activeDrainId,
              items: drains
                  .map(
                    (d) => DropdownMenuItem(
                      value: d.key,
                      child: Text(
                        '${d.key} (${t('start_short')} ${Fmt.ml(d.value)})',
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v == null) return;
                setState(() => selectedDrainId = v);
              },
              decoration: InputDecoration(labelText: t('drain_name')),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _quickBtn(
                  context,
                  '+20',
                  () => _addDrainOutput(caseId, activeDrainId, 20),
                ),
                _quickBtn(
                  context,
                  '+50',
                  () => _addDrainOutput(caseId, activeDrainId, 50),
                ),
                _quickBtn(
                  context,
                  '+100',
                  () => _addDrainOutput(caseId, activeDrainId, 100),
                ),
                _quickBtn(
                  context,
                  '+200',
                  () => _addDrainOutput(caseId, activeDrainId, 200),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: customDrainCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: false),
                    decoration: InputDecoration(
                      labelText: t('custom'),
                      suffixText: 'mL',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final parsed = _parsePositiveInt(customDrainCtrl.text);
                    if (parsed == null) {
                      _showInputError(context, t);
                      return;
                    }
                    _addDrainOutput(caseId, activeDrainId, parsed);
                    customDrainCtrl.clear();
                  },
                  child: Text(t('add')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _panelBloodLoss(
    BuildContext context,
    String Function(String) t,
    int caseId,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t('blood_loss'),
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            DropdownButtonFormField<BloodLossMethod>(
              initialValue: blMethod,
              items: BloodLossMethod.values
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text(_bloodMethodLabel(m, t)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => blMethod = v ?? blMethod),
              decoration: InputDecoration(labelText: t('method')),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _quickBtn(context, '+100', () => _addBloodLoss(caseId, 100)),
                _quickBtn(context, '+250', () => _addBloodLoss(caseId, 250)),
                _quickBtn(context, '+500', () => _addBloodLoss(caseId, 500)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: customBloodLossCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: false),
                    decoration: InputDecoration(
                      labelText: t('custom'),
                      suffixText: 'mL',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final parsed = _parsePositiveInt(customBloodLossCtrl.text);
                    if (parsed == null) {
                      _showInputError(context, t);
                      return;
                    }
                    _addBloodLoss(caseId, parsed);
                    customBloodLossCtrl.clear();
                  },
                  child: Text(t('add')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _quickBtn(BuildContext context, String text, VoidCallback onTap) {
    return FilledButton.tonal(
      onPressed: onTap,
      child: Text(text),
    );
  }

  int? _parsePositiveInt(String value) {
    final parsed = int.tryParse(value.trim());
    if (parsed == null || parsed <= 0) return null;
    return parsed;
  }

  String _intakeCategoryLabel(
    IntakeCategory category,
    String Function(String) t,
  ) {
    switch (category) {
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

  String _outputCategoryLabel(
    OutputCategory category,
    String Function(String) t,
  ) {
    switch (category) {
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

  String _bloodMethodLabel(
    BloodLossMethod method,
    String Function(String) t,
  ) {
    switch (method) {
      case BloodLossMethod.unspecified:
        return t('blood_method_unspecified');
      case BloodLossMethod.measured:
        return t('blood_method_measured');
      case BloodLossMethod.estimated:
        return t('blood_method_estimated');
    }
  }

  void _showInputError(BuildContext context, String Function(String) t) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t('input_positive_whole_ml')),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _addIntake(int caseId, int ml) async {
    await ref.read(eventsControllerProvider).addIntake(
          caseId: caseId,
          amountMl: ml,
          category: intakeCat,
        );
  }

  Future<void> _addOutput(int caseId, int ml, OutputCategory category) async {
    await ref.read(eventsControllerProvider).addOutput(
          caseId: caseId,
          amountMl: ml,
          category: category,
        );
  }

  Future<void> _addDrainOutput(int caseId, String drainId, int ml) async {
    await ref.read(eventsControllerProvider).addOutput(
          caseId: caseId,
          amountMl: ml,
          category: OutputCategory.drain,
          drainId: drainId,
        );
  }

  Future<void> _addBloodLoss(int caseId, int ml) async {
    await ref.read(eventsControllerProvider).addBloodLoss(
          caseId: caseId,
          amountMl: ml,
          method: blMethod,
        );
  }
}
