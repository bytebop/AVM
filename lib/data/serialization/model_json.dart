import '../../core/utils/enums.dart';
import '../../domain/models/case_baseline.dart';
import '../../domain/models/case_model.dart';
import '../../domain/models/case_settings.dart';
import '../../domain/models/fluid_event.dart';
import '../../domain/models/patient_profile.dart';

Map<String, dynamic> caseModelToJson(CaseModel caseModel) {
  return {
    'id': caseModel.id,
    'createdAt': caseModel.createdAt.toIso8601String(),
    'startTime': caseModel.startTime.toIso8601String(),
    'manualStartOffsetSeconds': caseModel.manualStartOffsetSeconds,
    'patient': {
      'weightKg': caseModel.patient.weightKg,
      'heightCm': caseModel.patient.heightCm,
      'sex': caseModel.patient.sex.name,
      'calcWeightMode': caseModel.patient.calcWeightMode.name,
    },
    'settings': {
      'maintenanceMode': caseModel.settings.maintenanceMode.name,
      'customMaintenanceMlPerH': caseModel.settings.customMaintenanceMlPerH,
      'surgicalNeedMode': caseModel.settings.surgicalNeedMode.name,
      'surgicalNeedSliderMlKgH': caseModel.settings.surgicalNeedSliderMlKgH,
      'surgicalNeedCustomMlKgH': caseModel.settings.surgicalNeedCustomMlKgH,
      'bloodReplacementMode': caseModel.settings.bloodReplacementMode.name,
      'bloodReplacementPreset': caseModel.settings.bloodReplacementPreset.name,
      'bloodReplacementCustom': {
        'x': caseModel.settings.bloodReplacementCustom.x,
        'y': caseModel.settings.bloodReplacementCustom.y,
      },
      'diuresisMode': caseModel.settings.diuresisMode.name,
      'diuresisPreset': {
        'x': caseModel.settings.diuresisPreset.x,
        'y': caseModel.settings.diuresisPreset.y,
      },
      'diuresisCustom': {
        'x': caseModel.settings.diuresisCustom.x,
        'y': caseModel.settings.diuresisCustom.y,
      },
      'enableRunningInfusions': caseModel.settings.enableRunningInfusions,
      'enableCharts': caseModel.settings.enableCharts,
    },
    'baseline': {
      'urineStartMl': caseModel.baseline.urineStartMl,
      'bloodLossStartMl': caseModel.baseline.bloodLossStartMl,
      'drainsStartMlById': caseModel.baseline.drainsStartMlById,
    },
  };
}

CaseModel caseModelFromJson(
  Map<String, dynamic> payload, {
  bool preserveId = true,
  DateTime? fallbackNow,
}) {
  final patientMap = mapFrom(payload['patient']);
  final settingsMap = mapFrom(payload['settings']);
  final baselineMap = mapFrom(payload['baseline']);
  const settingsDefaults = CaseSettings();
  final now = fallbackNow ?? DateTime.now();

  return CaseModel(
    id: preserveId ? intOr(payload['id'], 0) : 0,
    createdAt: dateTimeOr(payload['createdAt'], now),
    startTime: dateTimeOr(payload['startTime'], now),
    manualStartOffsetSeconds: intOr(payload['manualStartOffsetSeconds'], 0),
    patient: PatientProfile(
      weightKg: doubleOr(patientMap['weightKg'], 0),
      heightCm: doubleOr(patientMap['heightCm'], 0),
      sex: enumByName(Sex.values, patientMap['sex'], Sex.female),
      calcWeightMode: enumByName(
        CalcWeightMode.values,
        patientMap['calcWeightMode'],
        CalcWeightMode.actual,
      ),
    ),
    settings: CaseSettings(
      maintenanceMode: enumByName(
        MaintenanceMode.values,
        settingsMap['maintenanceMode'],
        settingsDefaults.maintenanceMode,
      ),
      customMaintenanceMlPerH: doubleOr(
        settingsMap['customMaintenanceMlPerH'],
        settingsDefaults.customMaintenanceMlPerH,
      ),
      surgicalNeedMode: enumByName(
        RateMode.values,
        settingsMap['surgicalNeedMode'],
        settingsDefaults.surgicalNeedMode,
      ),
      surgicalNeedSliderMlKgH: doubleOr(
        settingsMap['surgicalNeedSliderMlKgH'],
        settingsDefaults.surgicalNeedSliderMlKgH,
      ),
      surgicalNeedCustomMlKgH: doubleOr(
        settingsMap['surgicalNeedCustomMlKgH'],
        settingsDefaults.surgicalNeedCustomMlKgH,
      ),
      bloodReplacementMode: enumByName(
        RatioMode.values,
        settingsMap['bloodReplacementMode'],
        settingsDefaults.bloodReplacementMode,
      ),
      bloodReplacementPreset: enumByName(
        ReplacementPreset.values,
        settingsMap['bloodReplacementPreset'],
        settingsDefaults.bloodReplacementPreset,
      ),
      bloodReplacementCustom: ratioOr(
        settingsMap['bloodReplacementCustom'],
        settingsDefaults.bloodReplacementCustom,
      ),
      diuresisMode: enumByName(
        DiuresisMode.values,
        settingsMap['diuresisMode'],
        settingsDefaults.diuresisMode,
      ),
      diuresisPreset: ratioOr(
        settingsMap['diuresisPreset'],
        settingsDefaults.diuresisPreset,
      ),
      diuresisCustom: ratioOr(
        settingsMap['diuresisCustom'],
        settingsDefaults.diuresisCustom,
      ),
      enableRunningInfusions: boolOr(
        settingsMap['enableRunningInfusions'],
        settingsDefaults.enableRunningInfusions,
      ),
      enableCharts: boolOr(
        settingsMap['enableCharts'],
        settingsDefaults.enableCharts,
      ),
    ),
    baseline: CaseBaseline(
      urineStartMl: intOr(baselineMap['urineStartMl'], 0),
      bloodLossStartMl: intOr(baselineMap['bloodLossStartMl'], 0),
      drainsStartMlById: drainsMap(baselineMap['drainsStartMlById']),
    ),
  );
}

Map<String, dynamic> fluidEventToJson(FluidEvent event) {
  return {
    'id': event.id,
    'caseId': event.caseId,
    'timestamp': event.timestamp.toIso8601String(),
    'type': event.type.name,
    'amountMl': event.amountMl,
    'intakeCategory': event.intakeCategory.name,
    'outputCategory': event.outputCategory.name,
    'bloodLossMethod': event.bloodLossMethod.name,
    'drainId': event.drainId,
    'note': event.note,
  };
}

FluidEvent fluidEventFromJson(
  Map<String, dynamic> payload, {
  bool preserveId = true,
  bool preserveCaseId = true,
  DateTime? fallbackNow,
}) {
  return FluidEvent(
    id: preserveId ? intOr(payload['id'], 0) : 0,
    caseId: preserveCaseId ? intOr(payload['caseId'], 0) : 0,
    timestamp: dateTimeOr(payload['timestamp'], fallbackNow ?? DateTime.now()),
    type: enumByName(EventType.values, payload['type'], EventType.note),
    amountMl: intOr(payload['amountMl'], 0),
    intakeCategory: enumByName(
      IntakeCategory.values,
      payload['intakeCategory'],
      IntakeCategory.unspecified,
    ),
    outputCategory: enumByName(
      OutputCategory.values,
      payload['outputCategory'],
      OutputCategory.unspecified,
    ),
    bloodLossMethod: enumByName(
      BloodLossMethod.values,
      payload['bloodLossMethod'],
      BloodLossMethod.unspecified,
    ),
    drainId: payload['drainId']?.toString(),
    note: payload['note']?.toString(),
  );
}

Map<String, dynamic> mapFrom(dynamic value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) {
    return value.map((key, item) => MapEntry(key.toString(), item));
  }
  return const <String, dynamic>{};
}

Map<String, int> drainsMap(dynamic value) {
  final raw = mapFrom(value);
  return {for (final entry in raw.entries) entry.key: intOr(entry.value, 0)};
}

RatioXY ratioOr(dynamic value, RatioXY fallback) {
  final raw = mapFrom(value);
  return RatioXY(
    doubleOr(raw['x'], fallback.x),
    doubleOr(raw['y'], fallback.y),
  );
}

DateTime dateTimeOr(dynamic value, DateTime fallback) {
  final parsed = DateTime.tryParse(value?.toString() ?? '');
  return parsed ?? fallback;
}

int intOr(dynamic value, int fallback) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? fallback;
  return fallback;
}

double doubleOr(dynamic value, double fallback) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? fallback;
  return fallback;
}

bool boolOr(dynamic value, bool fallback) {
  if (value is bool) return value;
  if (value is String) {
    final normalized = value.toLowerCase();
    if (normalized == 'true') return true;
    if (normalized == 'false') return false;
  }
  return fallback;
}

T enumByName<T extends Enum>(List<T> values, dynamic raw, T fallback) {
  final name = raw?.toString();
  if (name == null) return fallback;
  for (final value in values) {
    if (value.name == name) return value;
  }
  return fallback;
}
