class Totals {
  final int intakeTotalMl;
  final int outputTotalMl;
  final int bloodLossTotalMl;

  final int baselineOutputMl;
  final int baselineBloodLossMl;

  final int effectiveOutputMl;
  final int effectiveBloodLossMl;

  final double maintenanceMlPerHour;
  final double surgicalNeedMlKgH;
  final double bloodReplacementFactor;
  final double diuresisReplacementFactor;

  final double hoursElapsed;

  final int targetMaintenanceMl;
  final int targetSurgicalMl;
  final int targetBloodReplacementMl;
  final int targetDiuresisReplacementMl;
  final int targetTotalMl;

  final int actualTotalMl;
  final int deltaMl;

  const Totals({
    required this.intakeTotalMl,
    required this.outputTotalMl,
    required this.bloodLossTotalMl,
    required this.baselineOutputMl,
    required this.baselineBloodLossMl,
    required this.effectiveOutputMl,
    required this.effectiveBloodLossMl,
    required this.maintenanceMlPerHour,
    required this.surgicalNeedMlKgH,
    required this.bloodReplacementFactor,
    required this.diuresisReplacementFactor,
    required this.hoursElapsed,
    required this.targetMaintenanceMl,
    required this.targetSurgicalMl,
    required this.targetBloodReplacementMl,
    required this.targetDiuresisReplacementMl,
    required this.targetTotalMl,
    required this.actualTotalMl,
    required this.deltaMl,
  });
}