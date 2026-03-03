import '../../core/utils/enums.dart';
import '../../core/utils/time_buckets.dart';
import '../models/case_model.dart';
import '../models/fluid_event.dart';
import '../models/derived/hourly_row.dart';
import 'maintenance.dart';

List<HourlyRow> deriveHourlyRows({
  required CaseModel c,
  required List<FluidEvent> events,
  required DateTime now,
  required double calcWeightKg,
}) {
  final start = c.effectiveStartTime;
  final buckets = buildHourlyBuckets(start, now);

  final maintenanceMlH = c.settings.maintenanceMode == MaintenanceMode.custom
      ? c.settings.customMaintenanceMlPerH
      : maintenance421MlPerHour(calcWeightKg);

  final surgicalMlH = c.settings.surgicalNeedMlKgH() * calcWeightKg;

  final bloodFactor = c.settings.bloodReplacementRatio().factor;
  final diurFactor = c.settings.diuresisRatio().factor;

  int cumBloodLoss = c.baseline.bloodLossStartMl;
  int cumOutput = c.baseline.urineStartMl + c.baseline.drainsStartTotal;

  final rows = <HourlyRow>[];

  for (final b in buckets) {
    final inBucket = events.where((e) => !e.timestamp.isBefore(b.start) && e.timestamp.isBefore(b.end)).toList();

    final intakeHr = inBucket.where((e) => e.type == EventType.intake).fold<int>(0, (a, e) => a + e.amountMl);
    final outputHr = inBucket.where((e) => e.type == EventType.output).fold<int>(0, (a, e) => a + e.amountMl);
    final bloodHr = inBucket.where((e) => e.type == EventType.bloodLoss).fold<int>(0, (a, e) => a + e.amountMl);

    cumOutput += outputHr;
    cumBloodLoss += bloodHr;

    final targetMaintenance = maintenanceMlH.round();
    final targetSurgical = surgicalMlH.round();
    final targetBlood = (cumBloodLoss * bloodFactor).round();
    final targetDiuresis = (cumOutput * diurFactor).round();
    final targetTotal = targetMaintenance + targetSurgical + targetBlood + targetDiuresis;

    rows.add(
      HourlyRow(
        hourIndex: b.hourIndex,
        label: "${b.hourIndex}–${b.hourIndex + 1} h",
        targetMaintenanceMl: targetMaintenance,
        targetSurgicalMl: targetSurgical,
        targetBloodReplacementMl: targetBlood,
        targetDiuresisReplacementMl: targetDiuresis,
        targetTotalMl: targetTotal,
        actualIntakeMl: intakeHr,
      ),
    );
  }

  return rows;
}