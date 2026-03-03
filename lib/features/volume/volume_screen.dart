import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/i18n/l10n.dart';
import '../../state/providers.dart';

import '../../core/utils/enums.dart';
import '../../core/utils/format.dart';
import '../../core/widgets/big_number_tile.dart';

import '../../domain/models/case_model.dart';
import '../../domain/models/fluid_event.dart';

import '../../domain/calculations/body_weight.dart';
import '../../domain/calculations/maintenance.dart';
import '../../domain/calculations/derive_totals.dart';
import '../../domain/calculations/derive_hourly.dart';

import 'widgets/hourly_table.dart';
import 'widgets/cumulative_chart.dart';

class VolumeScreen extends ConsumerStatefulWidget {
  const VolumeScreen({super.key});

  @override
  ConsumerState<VolumeScreen> createState() => _VolumeScreenState();
}

class _VolumeScreenState extends ConsumerState<VolumeScreen> {
  IntakeCategory intakeCat = IntakeCategory.crystalloid;
  OutputCategory outputCat = OutputCategory.urine;
  BloodLossMethod blMethod = BloodLossMethod.estimated;

  final customIntakeCtrl = TextEditingController(text: "100");
  final customOutputCtrl = TextEditingController(text: "100");
  final customBloodLossCtrl = TextEditingController(text: "100");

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
          if (caseModelOrNull == null) return Center(child: Text(t('no_active_case')));
          final c = caseModelOrNull;

          return eventsAsync.when(
            data: (eventsAny) {
              final events = (eventsAny).cast<FluidEvent>();

              final ibw = idealBodyWeightKg(heightCm: c.patient.heightCm, sex: c.patient.sex);
              final calcW = calculationWeightKg(
                actual: c.patient.weightKg,
                ideal: ibw,
                mode: c.patient.calcWeightMode,
              );

              final totals = deriveTotals(c: c, events: events, now: now, calcWeightKg: calcW);
              final hourly = deriveHourlyRows(c: c, events: events, now: now, calcWeightKg: calcW);

              final maintenanceMlH = c.settings.maintenanceMode == MaintenanceMode.custom
                  ? c.settings.customMaintenanceMlPerH
                  : maintenance421MlPerHour(calcW);

              final targetStr = Fmt.ml(totals.targetTotalMl);
              final actualStr = Fmt.ml(totals.actualTotalMl);
              final deltaStr = "${totals.deltaMl >= 0 ? '+' : ''}${Fmt.ml(totals.deltaMl)}";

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
                            "Elapsed: ${totals.hoursElapsed.toStringAsFixed(2)} h • "
                                "Maintenance: ${Fmt.mlph(maintenanceMlH)} • "
                                "Surgical: ${c.settings.surgicalNeedMlKgH().toStringAsFixed(2)} mL/kg/h • "
                                "Blood repl: ${c.settings.bloodReplacementRatio().label()} • "
                                "Diuresis repl: ${c.settings.diuresisRatio().label()}",
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _panelIntake(context, t, c.id),
                  _panelOutput(context, t, c.id),
                  _panelBloodLoss(context, t, c.id),

                  if (c.settings.enableCharts)
                    CumulativeChartCard(
                      title: t('cumulative_balance'),
                      caseModel: c,
                      events: events,
                      now: now,
                      totalsTarget: totals.targetTotalMl,
                    ),

                  HourlyTableCard(
                    maintenanceHeader: c.settings.maintenanceHeader(maintenanceMlH),
                    surgicalHeader: c.settings.surgicalHeader(c.settings.surgicalNeedMlKgH()),
                    bloodHeader: c.settings.bloodHeader(),
                    diuresisHeader: c.settings.diuresisHeader(),
                    rows: hourly,
                  ),

                  const SizedBox(height: 14),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text("Error loading events: $e")),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }

  Widget _panelIntake(BuildContext context, String Function(String) t, int caseId) {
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
              items: IntakeCategory.values.map((c) => DropdownMenuItem(value: c, child: Text(c.name))).toList(),
              onChanged: (v) => setState(() => intakeCat = v ?? intakeCat),
              decoration: InputDecoration(labelText: t('category')),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _quickBtn(context, "+50", () => _addIntake(caseId, 50)),
                _quickBtn(context, "+100", () => _addIntake(caseId, 100)),
                _quickBtn(context, "+250", () => _addIntake(caseId, 250)),
                _quickBtn(context, "+500", () => _addIntake(caseId, 500)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: customIntakeCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: false),
                    decoration: InputDecoration(labelText: t('custom'), suffixText: "mL"),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final v = int.tryParse(customIntakeCtrl.text) ?? 0;
                    if (v > 0) _addIntake(caseId, v);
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

  Widget _panelOutput(BuildContext context, String Function(String) t, int caseId) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t('output'), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            DropdownButtonFormField<OutputCategory>(
              initialValue: outputCat,
              items: OutputCategory.values.map((c) => DropdownMenuItem(value: c, child: Text(c.name))).toList(),
              onChanged: (v) => setState(() => outputCat = v ?? outputCat),
              decoration: InputDecoration(labelText: t('category')),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _quickBtn(context, "+50", () => _addOutput(caseId, 50)),
                _quickBtn(context, "+100", () => _addOutput(caseId, 100)),
                _quickBtn(context, "+200", () => _addOutput(caseId, 200)),
                _quickBtn(context, "+500", () => _addOutput(caseId, 500)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: customOutputCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: false),
                    decoration: InputDecoration(labelText: t('custom'), suffixText: "mL"),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final v = int.tryParse(customOutputCtrl.text) ?? 0;
                    if (v > 0) _addOutput(caseId, v);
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

  Widget _panelBloodLoss(BuildContext context, String Function(String) t, int caseId) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t('blood_loss'), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            DropdownButtonFormField<BloodLossMethod>(
              initialValue: blMethod,
              items: BloodLossMethod.values.map((m) => DropdownMenuItem(value: m, child: Text(m.name))).toList(),
              onChanged: (v) => setState(() => blMethod = v ?? blMethod),
              decoration: InputDecoration(labelText: t('method')),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _quickBtn(context, "+100", () => _addBloodLoss(caseId, 100)),
                _quickBtn(context, "+250", () => _addBloodLoss(caseId, 250)),
                _quickBtn(context, "+500", () => _addBloodLoss(caseId, 500)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: customBloodLossCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: false),
                    decoration: InputDecoration(labelText: t('custom'), suffixText: "mL"),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final v = int.tryParse(customBloodLossCtrl.text) ?? 0;
                    if (v > 0) _addBloodLoss(caseId, v);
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
    return FilledButton.tonal(onPressed: onTap, child: Text(text));
  }

  Future<void> _addIntake(int caseId, int ml) async {
    await ref.read(eventsControllerProvider).addIntake(caseId: caseId, amountMl: ml, category: intakeCat);
  }

  Future<void> _addOutput(int caseId, int ml) async {
    await ref.read(eventsControllerProvider).addOutput(caseId: caseId, amountMl: ml, category: outputCat);
  }

  Future<void> _addBloodLoss(int caseId, int ml) async {
    await ref.read(eventsControllerProvider).addBloodLoss(caseId: caseId, amountMl: ml, method: blMethod);
  }
}