import 'case_baseline.dart';
import 'case_settings.dart';
import 'patient_profile.dart';

class CaseModel {
  final int id;
  final DateTime createdAt;
  final DateTime startTime;
  final int manualStartOffsetSeconds;
  final PatientProfile patient;
  final CaseSettings settings;
  final CaseBaseline baseline;

  const CaseModel({
    required this.id,
    required this.createdAt,
    required this.startTime,
    required this.manualStartOffsetSeconds,
    required this.patient,
    required this.settings,
    required this.Casebaseline,
  });

  DateTime get effectiveStartTime => startTime.add(Duration(seconds: manualStartOffsetSeconds));

  CaseModel copyWith({
    int? id,
    DateTime? createdAt,
    DateTime? startTime,
    int? manualStartOffsetSeconds,
    PatientProfile? patient,
    CaseSettings? settings,
    CaseBaseline? Casebaseline,
  }) {
    return CaseModel(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      startTime: startTime ?? this.startTime,
      manualStartOffsetSeconds: manualStartOffsetSeconds ?? this.manualStartOffsetSeconds,
      patient: patient ?? this.patient,
      settings: settings ?? this.settings,
      Casebaseline: Casebaseline ?? this.Casebaseline,
    );
  }
}