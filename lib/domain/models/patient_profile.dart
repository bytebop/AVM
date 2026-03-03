import '../../core/utils/enums.dart';

class PatientProfile {
  final double weightKg;
  final double heightCm;
  final Sex sex;
  final CalcWeightMode calcWeightMode;

  const PatientProfile({
    required this.weightKg,
    required this.heightCm,
    required this.sex,
    this.calcWeightMode = CalcWeightMode.actual,
  });

  PatientProfile copyWith({
    double? weightKg,
    double? heightCm,
    Sex? sex,
    CalcWeightMode? calcWeightMode,
  }) {
    return PatientProfile(
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      sex: sex ?? this.sex,
      calcWeightMode: calcWeightMode ?? this.calcWeightMode,
    );
  }
}