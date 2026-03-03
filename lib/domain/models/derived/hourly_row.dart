class HourlyRow {
  final int hourIndex;
  final String label;

  final int targetMaintenanceMl;
  final int targetSurgicalMl;
  final int targetBloodReplacementMl;    // cumulative
  final int targetDiuresisReplacementMl; // cumulative
  final int targetTotalMl;

  final int actualIntakeMl; // within that hour

  const HourlyRow({
    required this.hourIndex,
    required this.label,
    required this.targetMaintenanceMl,
    required this.targetSurgicalMl,
    required this.targetBloodReplacementMl,
    required this.targetDiuresisReplacementMl,
    required this.targetTotalMl,
    required this.actualIntakeMl,
  });
}