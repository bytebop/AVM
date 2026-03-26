import 'package:isar/isar.dart';
import '../../../core/utils/enums.dart';

part 'case_entity.g.dart';

@embedded
class PatientEmbedded {
  double weightKg = 70;
  double heightCm = 170;

  @enumerated
  Sex sex = Sex.female;

  @enumerated
  CalcWeightMode calcWeightMode = CalcWeightMode.actual;
}

@embedded
class SettingsEmbedded {
  @enumerated
  MaintenanceMode maintenanceMode = MaintenanceMode.fourTwoOne;
  double customMaintenanceMlPerH = 100;

  @enumerated
  RateMode surgicalNeedMode = RateMode.slider;
  double surgicalNeedSliderMlKgH = 2.0;
  double surgicalNeedCustomMlKgH = 2.0;

  @enumerated
  RatioMode bloodReplacementMode = RatioMode.preset;

  @enumerated
  ReplacementPreset bloodReplacementPreset = ReplacementPreset.threeToOne;

  double bloodReplacementCustomX = 3;
  double bloodReplacementCustomY = 1;

  @enumerated
  DiuresisMode diuresisMode = DiuresisMode.none;

  double diuresisPresetX = 0;
  double diuresisPresetY = 1;

  double diuresisCustomX = 1;
  double diuresisCustomY = 1;

  bool enableRunningInfusions = false;
  bool enableCharts = true;
}

@embedded
class BaselineEmbedded {
  int urineStartMl = 0;
  int bloodLossStartMl = 0;

  // stored as "id=ml;id=ml"
  String drainsStartPacked = "";
}

@collection
class CaseEntity {
  CaseEntity() {
    patient = PatientEmbedded();
    settings = SettingsEmbedded();
    baseline = BaselineEmbedded();
  }

  Id id = Isar.autoIncrement;

  late DateTime createdAt;
  late DateTime startTime;
  int manualStartOffsetSeconds = 0;

  late PatientEmbedded patient;
  late SettingsEmbedded settings;
  late BaselineEmbedded baseline;
}
