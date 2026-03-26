class HourlyRow {
  final int hourIndex;
  final String label;

  final int targetMaintenanceMl;
  final int targetSurgicalMl;
  final int targetBloodReplacementMl;
  final int targetDiuresisReplacementMl;
  final int targetTotalMl;

  final int actualIntakeMl;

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
