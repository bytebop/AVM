import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/i18n/l10n.dart';
import '../../state/providers.dart';
import '../../core/utils/enums.dart';
import '../../core/utils/format.dart';
import '../../core/widgets/number_field.dart';
import '../../core/widgets/ratio_field.dart';
import '../../core/widgets/section_card.dart';
import '../../core/widgets/slider_with_custom.dart';

import '../../domain/models/case_model.dart';
import '../../domain/models/case_settings.dart';

import '../../domain/calculations/body_weight.dart';
import '../../domain/calculations/maintenance.dart';
import '../../domain/calculations/blood_volume.dart';

import '../lock/lock_screen.dart';
import 'widgets/baseline_dialog.dart';

class CaseSetupScreen extends ConsumerWidget {
  const CaseSetupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final latestCaseAsync = ref.watch(activeCaseStreamProvider);

    return Scaffold(
      body: latestCaseAsync.when(
        data: (caseModelOrNull) {
          if (caseModelOrNull == null) {
            return _NewCaseForm();
          }
          final c = caseModelOrNull;

          final ibw = idealBodyWeightKg(heightCm: c.patient.heightCm, sex: c.patient.sex);
          final calcW = calculationWeightKg(
            actual: c.patient.weightKg,
            ideal: ibw,
            mode: c.patient.calcWeightMode,
          );
          final maint = c.settings.maintenanceMode == MaintenanceMode.custom
              ? c.settings.customMaintenanceMlPerH
              : maintenance421MlPerHour(calcW);
          final ebv = estimatedBloodVolumeMl(calcWeightKg: calcW);

          return ListView(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                child: Row(
                  children: [
                    Text(t('case_setup_title'), style: Theme.of(context).textTheme.titleLarge),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.lock_outline),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const LockScreen()),
                      ),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t('tab_case'),
                child: _PatientEditor(caseModel: c),
              ),
              SectionCard(
                title: "Auto calculations",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("IBW: ${Fmt.kg(ibw)}"),
                    const SizedBox(height: 4),
                    Text("Calculation weight: ${Fmt.kg(calcW)} (${c.patient.calcWeightMode.name})"),
                    const SizedBox(height: 4),
                    Text("Maintenance: ${Fmt.mlph(maint)}"),
                    const SizedBox(height: 4),
                    Text("EBV: ${Fmt.ml(ebv)}"),
                  ],
                ),
              ),
              SectionCard(
                title: t('settings'),
                child: _SettingsEditor(caseModel: c, calcWeightKg: calcW),
              ),
              SectionCard(
                title: "Case start",
                child: _StartControls(caseModel: c),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }
}

class _NewCaseForm extends ConsumerStatefulWidget {
  @override
  ConsumerState<_NewCaseForm> createState() => _NewCaseFormState();
}

class _NewCaseFormState extends ConsumerState<_NewCaseForm> {
  double weightKg = 70;
  double heightCm = 170;
  Sex sex = Sex.female;

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    return ListView(
      children: [
        const SizedBox(height: 10),
        SectionCard(
          title: t('create_new_case'),
          child: Column(
            children: [
              NumberField(
                label: t('weight'),
                initialValue: weightKg,
                suffix: "kg",
                decimals: 1,
                onChanged: (v) => setState(() => weightKg = v),
              ),
              const SizedBox(height: 8),
              NumberField(
                label: t('height'),
                initialValue: heightCm,
                suffix: "cm",
                decimals: 0,
                onChanged: (v) => setState(() => heightCm = v),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<Sex>(
                initialValue: sex,
                items: [
                  DropdownMenuItem(value: Sex.female, child: Text(t('female'))),
                  DropdownMenuItem(value: Sex.male, child: Text(t('male'))),
                ],
                onChanged: (s) => setState(() => sex = s ?? Sex.female),
                decoration: InputDecoration(labelText: t('sex')),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () async {
                  final controller = ref.read(activeCaseProvider.notifier);
                  final created = await controller.createNewCase(
                    weightKg: weightKg,
                    heightCm: heightCm,
                    sex: sex,
                  );

                  final res = await showDialog<BaselineDialogResult>(
                    context: context,
                    builder: (_) => const BaselineDialog(),
                  );

                  if (res != null) {
                    final updated = created.copyWith(
                      baseline: Baseline(
                        urineStartMl: res.urineStartMl,
                        bloodLossStartMl: res.bloodLossStartMl,
                        drainsStartMlById: res.drainsStart,
                      ),
                    );
                    await controller.updateCase(updated);
                  }
                },
                icon: const Icon(Icons.play_arrow),
                label: Text(t('start_case')),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PatientEditor extends ConsumerWidget {
  final CaseModel caseModel;
  const _PatientEditor({required this.caseModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final controller = ref.read(activeCaseProvider.notifier);

    return Column(
      children: [
        NumberField(
          label: t('weight'),
          initialValue: caseModel.patient.weightKg,
          suffix: "kg",
          decimals: 1,
          onChanged: (v) => controller.updateCase(
            caseModel.copyWith(patient: caseModel.patient.copyWith(weightKg: v)),
          ),
        ),
        const SizedBox(height: 8),
        NumberField(
          label: t('height'),
          initialValue: caseModel.patient.heightCm,
          suffix: "cm",
          decimals: 0,
          onChanged: (v) => controller.updateCase(
            caseModel.copyWith(patient: caseModel.patient.copyWith(heightCm: v)),
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<Sex>(
          initialValue: caseModel.patient.sex,
          items: [
            DropdownMenuItem(value: Sex.female, child: Text(t('female'))),
            DropdownMenuItem(value: Sex.male, child: Text(t('male'))),
          ],
          onChanged: (s) {
            if (s == null) return;
            controller.updateCase(caseModel.copyWith(patient: caseModel.patient.copyWith(sex: s)));
          },
          decoration: InputDecoration(labelText: t('sex')),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<CalcWeightMode>(
          initialValue: caseModel.patient.calcWeightMode,
          items: CalcWeightMode.values.map((m) => DropdownMenuItem(value: m, child: Text(m.name))).toList(),
          onChanged: (m) {
            if (m == null) return;
            controller.updateCase(caseModel.copyWith(
              patient: caseModel.patient.copyWith(calcWeightMode: m),
            ));
          },
          decoration: const InputDecoration(labelText: "Calculation weight mode"),
        ),
      ],
    );
  }
}

class _SettingsEditor extends ConsumerWidget {
  final CaseModel caseModel;
  final double calcWeightKg;

  const _SettingsEditor({required this.caseModel, required this.calcWeightKg});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final controller = ref.read(activeCaseProvider.notifier);
    final s = caseModel.settings;

    final maintenanceMlH = s.maintenanceMode == MaintenanceMode.custom
        ? s.customMaintenanceMlPerH
        : maintenance421MlPerHour(calcWeightKg);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<MaintenanceMode>(
                initialValue: s.maintenanceMode,
                items: MaintenanceMode.values.map((m) => DropdownMenuItem(value: m, child: Text(m.name))).toList(),
                onChanged: (m) {
                  if (m == null) return;
                  controller.updateCase(caseModel.copyWith(settings: s.copyWith(maintenanceMode: m)));
                },
                decoration: InputDecoration(labelText: t('maintenance_mode')),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: NumberField(
                label: t('maintenance_custom'),
                initialValue: s.customMaintenanceMlPerH,
                suffix: "mL/h",
                decimals: 0,
                onChanged: (v) => controller.updateCase(
                  caseModel.copyWith(settings: s.copyWith(customMaintenanceMlPerH: v)),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text("Current maintenance: ${Fmt.mlph(maintenanceMlH)}"),
        const SizedBox(height: 14),

        SliderWithCustom(
          title: t('surgical_need'),
          min: 0.5,
          max: 3.0,
          sliderValue: s.surgicalNeedSliderMlKgH,
          customEnabled: s.surgicalNeedMode == RateMode.custom,
          customValue: s.surgicalNeedCustomMlKgH,
          unit: "mL/kg/h",
          onSliderChanged: (v) => controller.updateCase(
            caseModel.copyWith(settings: s.copyWith(surgicalNeedSliderMlKgH: v, surgicalNeedMode: RateMode.slider)),
          ),
          onCustomEnabledChanged: (enabled) => controller.updateCase(
            caseModel.copyWith(settings: s.copyWith(surgicalNeedMode: enabled ? RateMode.custom : RateMode.slider)),
          ),
          onCustomValueChanged: (v) => controller.updateCase(
            caseModel.copyWith(settings: s.copyWith(surgicalNeedCustomMlKgH: v)),
          ),
        ),
        const SizedBox(height: 14),

        DropdownButtonFormField<RatioMode>(
          initialValue: s.bloodReplacementMode,
          items: RatioMode.values.map((m) => DropdownMenuItem(value: m, child: Text(m.name))).toList(),
          onChanged: (m) {
            if (m == null) return;
            controller.updateCase(caseModel.copyWith(settings: s.copyWith(bloodReplacementMode: m)));
          },
          decoration: InputDecoration(labelText: t('blood_replacement_mode')),
        ),
        const SizedBox(height: 8),
        if (s.bloodReplacementMode == RatioMode.preset)
          DropdownButtonFormField<ReplacementPreset>(
            initialValue: s.bloodReplacementPreset,
            items: ReplacementPreset.values.map((p) => DropdownMenuItem(value: p, child: Text(p.name))).toList(),
            onChanged: (p) {
              if (p == null) return;
              controller.updateCase(caseModel.copyWith(settings: s.copyWith(bloodReplacementPreset: p)));
            },
            decoration: const InputDecoration(labelText: "Preset"),
          )
        else
          RatioField(
            label: "Custom ratio X:Y",
            value: s.bloodReplacementCustom.toRatioValue(),
            onChanged: (rv) => controller.updateCase(
              caseModel.copyWith(settings: s.copyWith(bloodReplacementCustom: RatioXY(rv.x, rv.y))),
            ),
          ),

        const SizedBox(height: 14),

        DropdownButtonFormField<DiuresisMode>(
          initialValue: s.diuresisMode,
          items: DiuresisMode.values.map((m) => DropdownMenuItem(value: m, child: Text(m.name))).toList(),
          onChanged: (m) {
            if (m == null) return;
            controller.updateCase(caseModel.copyWith(settings: s.copyWith(diuresisMode: m)));
          },
          decoration: InputDecoration(labelText: t('diuresis_mode')),
        ),
        const SizedBox(height: 8),
        if (s.diuresisMode == DiuresisMode.preset)
          RatioField(
            label: "Preset ratio X:Y",
            value: s.diuresisPreset.toRatioValue(),
            onChanged: (rv) => controller.updateCase(
              caseModel.copyWith(settings: s.copyWith(diuresisPreset: RatioXY(rv.x, rv.y))),
            ),
          )
        else if (s.diuresisMode == DiuresisMode.custom)
          RatioField(
            label: "Custom ratio X:Y",
            value: s.diuresisCustom.toRatioValue(),
            onChanged: (rv) => controller.updateCase(
              caseModel.copyWith(settings: s.copyWith(diuresisCustom: RatioXY(rv.x, rv.y))),
            ),
          )
        else
          const Text("No diuresis replacement (0:1)."),

        const SizedBox(height: 14),
        SwitchListTile(
          value: s.enableRunningInfusions,
          onChanged: (v) => controller.updateCase(caseModel.copyWith(settings: s.copyWith(enableRunningInfusions: v))),
          title: const Text("Enable running infusion mode (optional)"),
          subtitle: const Text("If disabled, only manual sums are tracked."),
        ),
        SwitchListTile(
          value: s.enableCharts,
          onChanged: (v) => controller.updateCase(caseModel.copyWith(settings: s.copyWith(enableCharts: v))),
          title: const Text("Enable charts"),
        ),
      ],
    );
  }
}

class _StartControls extends ConsumerWidget {
  final CaseModel caseModel;
  const _StartControls({required this.caseModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(activeCaseProvider.notifier);
    final offsetSec = caseModel.manualStartOffsetSeconds;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Start time: ${Fmt.hm(caseModel.startTime)}"),
        const SizedBox(height: 4),
        Text("Effective start: ${Fmt.hm(caseModel.effectiveStartTime)} (offset ${offsetSec}s)"),
        const SizedBox(height: 10),
        FilledButton.icon(
          onPressed: () async {
            final res = await showDialog<BaselineDialogResult>(
              context: context,
              builder: (_) => const BaselineDialog(),
            );
            if (res == null) return;

            final updated = caseModel.copyWith(
              baseline: Baseline(
                urineStartMl: res.urineStartMl,
                bloodLossStartMl: res.bloodLossStartMl,
                drainsStartMlById: res.drainsStart,
              ),
            );
            await controller.updateCase(updated);
          },
          icon: const Icon(Icons.edit_note),
          label: const Text("Edit baseline"),
        ),
        const SizedBox(height: 10),
        const Text("Adjust start time (manual):"),
        const SizedBox(height: 6),
        Row(
          children: [
            FilledButton(
              onPressed: () => controller.updateCase(caseModel.copyWith(manualStartOffsetSeconds: offsetSec - 60)),
              child: const Text("-1 min"),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: () => controller.updateCase(caseModel.copyWith(manualStartOffsetSeconds: offsetSec + 60)),
              child: const Text("+1 min"),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () => controller.updateCase(caseModel.copyWith(manualStartOffsetSeconds: 0)),
              child: const Text("Reset offset"),
            ),
          ],
        ),
      ],
    );
  }
}