import '../../../domain/models/case_baseline.dart';
import '../../../domain/models/case_model.dart';
import '../../../domain/models/case_settings.dart';
import '../../../domain/models/patient_profile.dart';
import '../collections/case_entity.dart';

String packDrains(Map<String, int> drains) {
  if (drains.isEmpty) return "";
  return drains.entries.map((e) => "${e.key}=${e.value}").join(";");
}

Map<String, int> unpackDrains(String packed) {
  if (packed.trim().isEmpty) return {};
  final out = <String, int>{};
  for (final item in packed.split(";")) {
    final kv = item.split("=");
    if (kv.length != 2) continue;
    final k = kv[0].trim();
    final v = int.tryParse(kv[1].trim()) ?? 0;
    if (k.isNotEmpty) out[k] = v;
  }
  return out;
}

CaseModel toCaseModel(CaseEntity e) {
  return CaseModel(
    id: e.id,
    createdAt: e.createdAt,
    startTime: e.startTime,
    manualStartOffsetSeconds: e.manualStartOffsetSeconds,
    patient: PatientProfile(
      weightKg: e.patient.weightKg,
      heightCm: e.patient.heightCm,
      sex: e.patient.sex,
      calcWeightMode: e.patient.calcWeightMode,
    ),
    settings: CaseSettings(
      maintenanceMode: e.settings.maintenanceMode,
      customMaintenanceMlPerH: e.settings.customMaintenanceMlPerH,
      surgicalNeedMode: e.settings.surgicalNeedMode,
      surgicalNeedSliderMlKgH: e.settings.surgicalNeedSliderMlKgH,
      surgicalNeedCustomMlKgH: e.settings.surgicalNeedCustomMlKgH,
      bloodReplacementMode: e.settings.bloodReplacementMode,
      bloodReplacementPreset: e.settings.bloodReplacementPreset,
      bloodReplacementCustom: RatioXY(e.settings.bloodReplacementCustomX, e.settings.bloodReplacementCustomY),
      diuresisMode: e.settings.diuresisMode,
      diuresisPreset: RatioXY(e.settings.diuresisPresetX, e.settings.diuresisPresetY),
      diuresisCustom: RatioXY(e.settings.diuresisCustomX, e.settings.diuresisCustomY),
      enableRunningInfusions: e.settings.enableRunningInfusions,
      enableCharts: e.settings.enableCharts,
    ),
    baseline: CaseBaseline(
      urineStartMl: e.baseline.urineStartMl,
      bloodLossStartMl: e.baseline.bloodLossStartMl,
      drainsStartMlById: unpackDrains(e.baseline.drainsStartPacked),
    ),
  );
}

void applyCaseModel(CaseEntity e, CaseModel m) {
  e.createdAt = m.createdAt;
  e.startTime = m.startTime;
  e.manualStartOffsetSeconds = m.manualStartOffsetSeconds;

  e.patient.weightKg = m.patient.weightKg;
  e.patient.heightCm = m.patient.heightCm;
  e.patient.sex = m.patient.sex;
  e.patient.calcWeightMode = m.patient.calcWeightMode;

  e.settings.maintenanceMode = m.settings.maintenanceMode;
  e.settings.customMaintenanceMlPerH = m.settings.customMaintenanceMlPerH;

  e.settings.surgicalNeedMode = m.settings.surgicalNeedMode;
  e.settings.surgicalNeedSliderMlKgH = m.settings.surgicalNeedSliderMlKgH;
  e.settings.surgicalNeedCustomMlKgH = m.settings.surgicalNeedCustomMlKgH;

  e.settings.bloodReplacementMode = m.settings.bloodReplacementMode;
  e.settings.bloodReplacementPreset = m.settings.bloodReplacementPreset;
  e.settings.bloodReplacementCustomX = m.settings.bloodReplacementCustom.x;
  e.settings.bloodReplacementCustomY = m.settings.bloodReplacementCustom.y;

  e.settings.diuresisMode = m.settings.diuresisMode;
  e.settings.diuresisPresetX = m.settings.diuresisPreset.x;
  e.settings.diuresisPresetY = m.settings.diuresisPreset.y;
  e.settings.diuresisCustomX = m.settings.diuresisCustom.x;
  e.settings.diuresisCustomY = m.settings.diuresisCustom.y;

  e.settings.enableRunningInfusions = m.settings.enableRunningInfusions;
  e.settings.enableCharts = m.settings.enableCharts;

  e.baseline.urineStartMl = m.baseline.urineStartMl;
  e.baseline.bloodLossStartMl = m.baseline.bloodLossStartMl;
  e.baseline.drainsStartPacked = packDrains(m.baseline.drainsStartMlById);
}