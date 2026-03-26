import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/i18n/l10n.dart';
import '../../core/assets/app_assets.dart';
import '../../core/utils/enums.dart';
import '../../core/utils/format.dart';
import '../../core/widgets/number_field.dart';
import '../../core/widgets/png_asset_icon.dart';
import '../../core/widgets/ratio_field.dart';
import '../../core/widgets/section_card.dart';
import '../../domain/calculations/blood_volume.dart';
import '../../domain/calculations/body_weight.dart';
import '../../domain/calculations/maintenance.dart';
import '../../domain/models/case_baseline.dart';
import '../../domain/models/case_model.dart';
import '../../domain/models/case_settings.dart';
import '../../domain/models/patient_profile.dart';
import '../../state/providers.dart';
import '../lock/lock_screen.dart';
import 'protocol_io.dart';
import 'widgets/baseline_dialog.dart';

enum _SurgicalNeedChoice { standard2, custom }

enum _BloodReplacementChoice { ratio3to1, ratio2to1, ratio1to1, custom }

enum _DiuresisChoice { none, ratio1to1, ratio2to1, ratio3to1, custom }

String _protocolStorageLabel(
  String Function(String) t,
  ProtocolStorageKind storageKind,
  String? location,
) {
  switch (storageKind) {
    case ProtocolStorageKind.fileSystem:
      return location ?? '';
    case ProtocolStorageKind.browserStorage:
      return t('browser_storage');
  }
}

Future<void> _loadSavedProtocol(
  BuildContext context,
  WidgetRef ref,
  String Function(String) t,
) async {
  try {
    final entries = await listSavedProtocolEntries();
    if (entries.isEmpty) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t('no_saved_protocols')),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    if (!context.mounted) return;

    final selected = await showDialog<SavedProtocolEntry>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(t('select_saved_protocol')),
        content: SizedBox(
          width: double.maxFinite,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 360),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: entries.length,
              itemBuilder: (_, index) {
                final entry = entries[index];
                return ListTile(
                  title: Text(
                    entry.fileName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${Fmt.ymd(entry.modifiedAt)} ${Fmt.hm(entry.modifiedAt)}',
                  ),
                  onTap: () => Navigator.of(dialogContext).pop(entry),
                );
              },
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(t('cancel')),
          ),
        ],
      ),
    );

    if (selected == null || !context.mounted) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(t('load_protocol_title')),
        content: Text(t('load_protocol_message')),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(t('cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(t('confirm')),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    final raw = await readSavedProtocolEntry(selected);
    final protocol = decodeSavedProtocolString(raw);

    final eventRepo = ref.read(eventRepositoryProvider);
    final caseRepo = ref.read(caseRepositoryProvider);
    final controller = ref.read(activeCaseProvider.notifier);

    await eventRepo.clearAll();
    await caseRepo.clearAll();

    final storedCase = await caseRepo.createCase(protocol.caseModel);
    for (final event in protocol.events) {
      await eventRepo.addEvent(copyEventToCase(event, storedCase.id));
    }

    controller.setActiveCaseId(storedCase.id);

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${t('loaded_from')}: '
          '${_protocolStorageLabel(t, selected.storageKind, selected.location)}',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  } catch (_) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(t('load_failed')),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class CaseSetupScreen extends ConsumerWidget {
  const CaseSetupScreen({super.key});

  String _calcModeLabel(CalcWeightMode mode, String Function(String) t) {
    switch (mode) {
      case CalcWeightMode.actual:
        return t('calc_mode_actual');
      case CalcWeightMode.ideal:
        return t('calc_mode_ideal');
      case CalcWeightMode.adjusted:
        return t('calc_mode_adjusted');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final latestCaseAsync = ref.watch(activeCaseStreamProvider);

    return latestCaseAsync.when(
      data: (caseModelOrNull) {
        if (caseModelOrNull == null) {
          return _NewCaseForm();
        }
        final c = caseModelOrNull;

        Future<void> resetAll() async {
          final confirm = await showDialog<bool>(
            context: context,
            builder: (_) => AlertDialog(
              title: Text(t('reset_all_title')),
              content: Text(t('reset_all_message')),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(t('cancel')),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(t('confirm')),
                ),
              ],
            ),
          );

          if (confirm != true) return;

          final eventRepo = ref.read(eventRepositoryProvider);
          final caseRepo = ref.read(caseRepositoryProvider);

          await eventRepo.clearAll();
          await caseRepo.clearAll();
          ref.read(activeCaseProvider.notifier).setActiveCaseId(null);

          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(t('reset_all')),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }

        Future<void> saveProtocol() async {
          try {
            final eventRepo = ref.read(eventRepositoryProvider);
            final events = await eventRepo.getEventsForCase(c.id);

            final stamp = DateTime.now()
                .toIso8601String()
                .replaceAll(':', '-')
                .replaceAll('.', '-');
            final saveResult = await saveProtocolContent(
              suggestedFileName: 'protocol_case_${c.id}_$stamp.json',
              content: encodeSavedProtocolString(caseModel: c, events: events),
            );

            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${t('saved_to')}: '
                  '${_protocolStorageLabel(t, saveResult.storageKind, saveResult.location)}',
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
          } catch (_) {
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(t('save_failed')),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        }

        final ibw = idealBodyWeightKg(
          heightCm: c.patient.heightCm,
          sex: c.patient.sex,
        );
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
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          t('case_setup_title'),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.lock_outline),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const LockScreen()),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: resetAll,
                        icon: const PngAssetIcon(
                          assetPath: AppAssets.resetAllIcon,
                          size: 24,
                          scale: 1.08,
                        ),
                        label: Text(t('reset_all')),
                      ),
                      FilledButton.icon(
                        onPressed: saveProtocol,
                        icon: const PngAssetIcon(
                          assetPath: AppAssets.saveIcon,
                          size: 24,
                          scale: 1.08,
                        ),
                        label: Text(t('save_protocol')),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _loadSavedProtocol(context, ref, t),
                        icon: const PngAssetIcon(
                          assetPath: AppAssets.loadIcon,
                          size: 24,
                          scale: 1.08,
                        ),
                        label: Text(t('load_protocol')),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SectionCard(
              title: t('patient_data'),
              child: _PatientEditor(caseModel: c),
            ),
            SectionCard(
              title: t('auto_calculations'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${t('auto_ibw')}: ${Fmt.kg(ibw)}'),
                  const SizedBox(height: 4),
                  Text(
                    '${t('auto_calc_weight')}: ${Fmt.kg(calcW)} (${_calcModeLabel(c.patient.calcWeightMode, t)})',
                  ),
                  const SizedBox(height: 4),
                  Text('${t('auto_maintenance')}: ${Fmt.mlph(maint)}'),
                  const SizedBox(height: 4),
                  Text('${t('auto_ebv')}: ${Fmt.ml(ebv)}'),
                ],
              ),
            ),
            SectionCard(
              title: t('settings'),
              child: _SettingsEditor(caseModel: c, calcWeightKg: calcW),
            ),
            SectionCard(
              title: t('baseline_at_start'),
              child: _BaselineSetupControls(caseModel: c),
            ),
            SectionCard(
              title: t('case_start'),
              child: _StartControls(caseModel: c),
            ),
          ],
        );
      },
      loading: () => Column(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 18),
            child: CircularProgressIndicator(),
          ),
          const SizedBox(height: 8),
          Expanded(child: _NewCaseForm()),
        ],
      ),
      error: (e, _) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
            child: Text('Case load error: $e'),
          ),
          Expanded(child: _NewCaseForm()),
        ],
      ),
    );
  }
}

class _NewCaseForm extends ConsumerStatefulWidget {
  @override
  ConsumerState<_NewCaseForm> createState() => _NewCaseFormState();
}

class _NewCaseFormState extends ConsumerState<_NewCaseForm> {
  final TextEditingController _weightCtrl = TextEditingController();
  final TextEditingController _heightCtrl = TextEditingController();
  Sex sex = Sex.female;

  double? _parseNumber(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) return null;
    return double.tryParse(normalized);
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);
    final weight = _parseNumber(_weightCtrl.text);
    final height = _parseNumber(_heightCtrl.text);
    final canStart = (weight ?? 0) > 0 && (height ?? 0) > 0;

    return ListView(
      children: [
        const SizedBox(height: 10),
        SectionCard(
          title: t('create_new_case'),
          child: Column(
            children: [
              TextField(
                controller: _weightCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: t('weight'),
                  suffixText: 'kg',
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _heightCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: t('height'),
                  suffixText: 'cm',
                ),
                onChanged: (_) => setState(() {}),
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
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: canStart
                          ? () async {
                              final parsedWeight = _parseNumber(
                                _weightCtrl.text,
                              );
                              final parsedHeight = _parseNumber(
                                _heightCtrl.text,
                              );
                              if (parsedWeight == null ||
                                  parsedWeight <= 0 ||
                                  parsedHeight == null ||
                                  parsedHeight <= 0) {
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Please enter valid weight and height.',
                                    ),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }

                              final controller = ref.read(
                                activeCaseProvider.notifier,
                              );
                              await controller.createNewCase(
                                weightKg: parsedWeight,
                                heightCm: parsedHeight,
                                sex: sex,
                              );
                              // Enforce freshly entered patient data on the active case.
                              await controller.updateCaseWith(
                                (current) => current.copyWith(
                                  patient: current.patient.copyWith(
                                    weightKg: parsedWeight,
                                    heightCm: parsedHeight,
                                    sex: sex,
                                  ),
                                ),
                              );
                              if (!context.mounted) return;

                              final res =
                                  await showDialog<BaselineDialogResult>(
                                context: context,
                                builder: (_) => const BaselineDialog(),
                              );

                              if (res != null) {
                                await controller.updateCaseWith(
                                  (current) => current.copyWith(
                                    baseline: CaseBaseline(
                                      urineStartMl: res.urineStartMl,
                                      bloodLossStartMl: res.bloodLossStartMl,
                                      drainsStartMlById: res.drainsStart,
                                    ),
                                  ),
                                );
                              }
                            }
                          : null,
                      icon: const Icon(Icons.play_arrow),
                      label: Text(t('start_case')),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _loadSavedProtocol(context, ref, t),
                      icon: const PngAssetIcon(
                        assetPath: AppAssets.loadIcon,
                        size: 24,
                        scale: 1.08,
                      ),
                      label: Text(t('load_protocol')),
                    ),
                  ),
                ],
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

  String _calcModeLabel(CalcWeightMode mode, String Function(String) t) {
    switch (mode) {
      case CalcWeightMode.actual:
        return t('calc_mode_actual');
      case CalcWeightMode.ideal:
        return t('calc_mode_ideal');
      case CalcWeightMode.adjusted:
        return t('calc_mode_adjusted');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final controller = ref.read(activeCaseProvider.notifier);
    Future<void> updatePatient(
      PatientProfile Function(PatientProfile patient) patch,
    ) {
      return controller.updateCaseWith(
        (current) => current.copyWith(patient: patch(current.patient)),
      );
    }

    return Column(
      children: [
        NumberField(
          key: ValueKey('patient_weight_${caseModel.id}'),
          label: t('weight'),
          initialValue: caseModel.patient.weightKg,
          suffix: 'kg',
          decimals: 1,
          onChanged: (v) => updatePatient((p) => p.copyWith(weightKg: v)),
        ),
        const SizedBox(height: 8),
        NumberField(
          key: ValueKey('patient_height_${caseModel.id}'),
          label: t('height'),
          initialValue: caseModel.patient.heightCm,
          suffix: 'cm',
          decimals: 0,
          onChanged: (v) => updatePatient((p) => p.copyWith(heightCm: v)),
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
            updatePatient((p) => p.copyWith(sex: s));
          },
          decoration: InputDecoration(labelText: t('sex')),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<CalcWeightMode>(
          initialValue: caseModel.patient.calcWeightMode,
          items: CalcWeightMode.values
              .map(
                (m) => DropdownMenuItem(
                  value: m,
                  child: Text(_calcModeLabel(m, t)),
                ),
              )
              .toList(),
          onChanged: (m) {
            if (m == null) return;
            updatePatient((p) => p.copyWith(calcWeightMode: m));
          },
          decoration: InputDecoration(
            labelText: '${t('auto_calc_weight')} mode',
          ),
        ),
      ],
    );
  }
}

class _SettingsEditor extends ConsumerWidget {
  final CaseModel caseModel;
  final double calcWeightKg;

  const _SettingsEditor({required this.caseModel, required this.calcWeightKg});

  static bool _ratioEquals(RatioXY ratio, double x, double y) {
    return (ratio.x - x).abs() < 0.0001 && (ratio.y - y).abs() < 0.0001;
  }

  static _BloodReplacementChoice _bloodChoiceFrom(CaseSettings s) {
    if (s.bloodReplacementMode == RatioMode.custom) {
      return _BloodReplacementChoice.custom;
    }
    switch (s.bloodReplacementPreset) {
      case ReplacementPreset.oneToOne:
        return _BloodReplacementChoice.ratio1to1;
      case ReplacementPreset.twoToOne:
        return _BloodReplacementChoice.ratio2to1;
      case ReplacementPreset.threeToOne:
        return _BloodReplacementChoice.ratio3to1;
    }
  }

  static _DiuresisChoice _diuresisChoiceFrom(CaseSettings s) {
    if (s.diuresisMode == DiuresisMode.none) return _DiuresisChoice.none;
    if (s.diuresisMode == DiuresisMode.custom) return _DiuresisChoice.custom;

    final preset = s.diuresisPreset;
    if (_ratioEquals(preset, 1, 1)) return _DiuresisChoice.ratio1to1;
    if (_ratioEquals(preset, 2, 1)) return _DiuresisChoice.ratio2to1;
    if (_ratioEquals(preset, 3, 1)) return _DiuresisChoice.ratio3to1;
    return _DiuresisChoice.custom;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(appLangProvider);
    String t(String k) => L10n.tr(context, k, lang);

    final controller = ref.read(activeCaseProvider.notifier);
    final s = caseModel.settings;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    Future<void> updateSettings(
      CaseSettings Function(CaseSettings settings) patch,
    ) {
      return controller.updateCaseWith(
        (current) => current.copyWith(settings: patch(current.settings)),
      );
    }

    final maintenanceMlH = s.maintenanceMode == MaintenanceMode.custom
        ? s.customMaintenanceMlPerH
        : maintenance421MlPerHour(calcWeightKg);

    final surgicalChoice = s.surgicalNeedMode == RateMode.custom
        ? _SurgicalNeedChoice.custom
        : _SurgicalNeedChoice.standard2;

    final bloodChoice = _bloodChoiceFrom(s);
    final diuresisChoice = _diuresisChoiceFrom(s);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<MaintenanceMode>(
          key: ValueKey('maintenance_mode_${s.maintenanceMode.name}'),
          initialValue: s.maintenanceMode,
          items: [
            DropdownMenuItem(
              value: MaintenanceMode.fourTwoOne,
              child: Text(MaintenanceMode.fourTwoOne.label()),
            ),
            DropdownMenuItem(
              value: MaintenanceMode.custom,
              child: Text(
                MaintenanceMode.custom.label(),
                style: TextStyle(color: muted),
              ),
            ),
          ],
          onChanged: (m) {
            if (m == null) return;
            updateSettings((settings) => settings.copyWith(maintenanceMode: m));
          },
          decoration: InputDecoration(labelText: t('maintenance_mode')),
        ),
        if (s.maintenanceMode == MaintenanceMode.custom) ...[
          const SizedBox(height: 8),
          NumberField(
            key: ValueKey('maintenance_custom_${caseModel.id}'),
            label: t('maintenance_custom'),
            initialValue: s.customMaintenanceMlPerH,
            suffix: 'mL/h',
            decimals: 0,
            onChanged: (v) => updateSettings(
              (settings) => settings.copyWith(customMaintenanceMlPerH: v),
            ),
          ),
        ],
        const SizedBox(height: 10),
        Text(
          '${t('maintenance_current')}: ${Fmt.mlph(maintenanceMlH)}',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<_SurgicalNeedChoice>(
          key: ValueKey('surgical_need_mode_${surgicalChoice.name}'),
          initialValue: surgicalChoice,
          items: [
            DropdownMenuItem(
              value: _SurgicalNeedChoice.standard2,
              child: Text(t('standard_2_mlkg')),
            ),
            DropdownMenuItem(
              value: _SurgicalNeedChoice.custom,
              child: Text(t('custom'), style: TextStyle(color: muted)),
            ),
          ],
          onChanged: (choice) {
            if (choice == null) return;
            if (choice == _SurgicalNeedChoice.custom) {
              updateSettings(
                (settings) =>
                    settings.copyWith(surgicalNeedMode: RateMode.custom),
              );
            } else {
              updateSettings(
                (settings) => settings.copyWith(
                  surgicalNeedMode: RateMode.slider,
                  surgicalNeedSliderMlKgH: 2.0,
                ),
              );
            }
          },
          decoration: InputDecoration(labelText: t('surgical_need_mode')),
        ),
        if (surgicalChoice == _SurgicalNeedChoice.custom) ...[
          const SizedBox(height: 8),
          NumberField(
            key: ValueKey('surgical_custom_${caseModel.id}'),
            label: t('custom_value'),
            initialValue: s.surgicalNeedCustomMlKgH,
            suffix: 'mL/kg/h',
            decimals: 2,
            onChanged: (v) => updateSettings(
              (settings) => settings.copyWith(surgicalNeedCustomMlKgH: v),
            ),
          ),
        ],
        const SizedBox(height: 14),
        DropdownButtonFormField<_BloodReplacementChoice>(
          key: ValueKey('blood_replacement_mode_${bloodChoice.name}'),
          initialValue: bloodChoice,
          items: [
            const DropdownMenuItem(
              value: _BloodReplacementChoice.ratio3to1,
              child: Text('3:1'),
            ),
            const DropdownMenuItem(
              value: _BloodReplacementChoice.ratio2to1,
              child: Text('2:1'),
            ),
            const DropdownMenuItem(
              value: _BloodReplacementChoice.ratio1to1,
              child: Text('1:1'),
            ),
            DropdownMenuItem(
              value: _BloodReplacementChoice.custom,
              child: Text(t('custom'), style: TextStyle(color: muted)),
            ),
          ],
          onChanged: (choice) {
            if (choice == null) return;
            switch (choice) {
              case _BloodReplacementChoice.ratio3to1:
                updateSettings(
                  (settings) => settings.copyWith(
                    bloodReplacementMode: RatioMode.preset,
                    bloodReplacementPreset: ReplacementPreset.threeToOne,
                  ),
                );
                break;
              case _BloodReplacementChoice.ratio2to1:
                updateSettings(
                  (settings) => settings.copyWith(
                    bloodReplacementMode: RatioMode.preset,
                    bloodReplacementPreset: ReplacementPreset.twoToOne,
                  ),
                );
                break;
              case _BloodReplacementChoice.ratio1to1:
                updateSettings(
                  (settings) => settings.copyWith(
                    bloodReplacementMode: RatioMode.preset,
                    bloodReplacementPreset: ReplacementPreset.oneToOne,
                  ),
                );
                break;
              case _BloodReplacementChoice.custom:
                updateSettings(
                  (settings) =>
                      settings.copyWith(bloodReplacementMode: RatioMode.custom),
                );
                break;
            }
          },
          decoration: InputDecoration(labelText: t('blood_replacement')),
        ),
        if (bloodChoice == _BloodReplacementChoice.custom) ...[
          const SizedBox(height: 8),
          RatioField(
            key: ValueKey('blood_ratio_custom_${caseModel.id}'),
            label: '${t('custom')} X:Y',
            value: s.bloodReplacementCustom.toRatioValue(),
            onChanged: (rv) => updateSettings(
              (settings) => settings.copyWith(
                bloodReplacementCustom: RatioXY(rv.x, rv.y),
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        DropdownButtonFormField<_DiuresisChoice>(
          key: ValueKey('diuresis_mode_${diuresisChoice.name}'),
          initialValue: diuresisChoice,
          items: [
            DropdownMenuItem(
              value: _DiuresisChoice.none,
              child: Text(t('none_ratio')),
            ),
            const DropdownMenuItem(
              value: _DiuresisChoice.ratio1to1,
              child: Text('1:1'),
            ),
            const DropdownMenuItem(
              value: _DiuresisChoice.ratio2to1,
              child: Text('2:1'),
            ),
            const DropdownMenuItem(
              value: _DiuresisChoice.ratio3to1,
              child: Text('3:1'),
            ),
            DropdownMenuItem(
              value: _DiuresisChoice.custom,
              child: Text(t('custom'), style: TextStyle(color: muted)),
            ),
          ],
          onChanged: (choice) {
            if (choice == null) return;
            switch (choice) {
              case _DiuresisChoice.none:
                updateSettings(
                  (settings) =>
                      settings.copyWith(diuresisMode: DiuresisMode.none),
                );
                break;
              case _DiuresisChoice.ratio1to1:
                updateSettings(
                  (settings) => settings.copyWith(
                    diuresisMode: DiuresisMode.preset,
                    diuresisPreset: const RatioXY(1, 1),
                  ),
                );
                break;
              case _DiuresisChoice.ratio2to1:
                updateSettings(
                  (settings) => settings.copyWith(
                    diuresisMode: DiuresisMode.preset,
                    diuresisPreset: const RatioXY(2, 1),
                  ),
                );
                break;
              case _DiuresisChoice.ratio3to1:
                updateSettings(
                  (settings) => settings.copyWith(
                    diuresisMode: DiuresisMode.preset,
                    diuresisPreset: const RatioXY(3, 1),
                  ),
                );
                break;
              case _DiuresisChoice.custom:
                updateSettings(
                  (settings) =>
                      settings.copyWith(diuresisMode: DiuresisMode.custom),
                );
                break;
            }
          },
          decoration: InputDecoration(labelText: t('diuresis_replacement')),
        ),
        if (diuresisChoice == _DiuresisChoice.custom) ...[
          const SizedBox(height: 8),
          RatioField(
            key: ValueKey('diuresis_ratio_custom_${caseModel.id}'),
            label: '${t('custom')} X:Y',
            value: s.diuresisCustom.toRatioValue(),
            onChanged: (rv) => updateSettings(
              (settings) =>
                  settings.copyWith(diuresisCustom: RatioXY(rv.x, rv.y)),
            ),
          ),
        ],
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

    Future<void> updateStartOffset(int deltaSeconds) {
      return controller.updateCaseWith(
        (current) => current.copyWith(
          manualStartOffsetSeconds:
              current.manualStartOffsetSeconds + deltaSeconds,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Start time: ${Fmt.hm(caseModel.startTime)}'),
        const SizedBox(height: 4),
        Text(
          'Effective start: ${Fmt.hm(caseModel.effectiveStartTime)} (offset ${offsetSec}s)',
        ),
        const SizedBox(height: 10),
        const Text('Adjust start time (manual):'),
        const SizedBox(height: 6),
        Row(
          children: [
            FilledButton(
              onPressed: () => updateStartOffset(-60),
              child: const Text('-1 min'),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: () => updateStartOffset(60),
              child: const Text('+1 min'),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () => controller.updateCaseWith(
                (current) => current.copyWith(manualStartOffsetSeconds: 0),
              ),
              child: const Text('Reset offset'),
            ),
          ],
        ),
      ],
    );
  }
}

class _BaselineSetupControls extends ConsumerWidget {
  final CaseModel caseModel;
  const _BaselineSetupControls({required this.caseModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(activeCaseProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Foley: ${Fmt.ml(caseModel.baseline.urineStartMl)} | '
          'Blood: ${Fmt.ml(caseModel.baseline.bloodLossStartMl)} | '
          'Drains: ${Fmt.ml(caseModel.baseline.drainsStartTotal)}',
        ),
        const SizedBox(height: 10),
        FilledButton(
          onPressed: () async {
            final res = await showDialog<BaselineDialogResult>(
              context: context,
              builder: (_) => const BaselineDialog(),
            );
            if (res == null) return;

            await controller.updateCaseWith(
              (current) => current.copyWith(
                baseline: CaseBaseline(
                  urineStartMl: res.urineStartMl,
                  bloodLossStartMl: res.bloodLossStartMl,
                  drainsStartMlById: res.drainsStart,
                ),
              ),
            );
          },
          child: const Text('Edit baseline'),
        ),
      ],
    );
  }
}
