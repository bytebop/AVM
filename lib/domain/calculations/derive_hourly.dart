import '../../core/utils/enums.dart';
import '../../core/utils/time_buckets.dart';
import '../models/case_model.dart';
import '../models/derived/hourly_row.dart';
import '../models/fluid_event.dart';
import 'maintenance.dart';

List<HourlyRow> deriveHourlyRows({
  required CaseModel c,
  required List<FluidEvent> events,
  required DateTime now,
  required double calcWeightKg,
}) {
  final start = c.effectiveStartTime;
  final safeNow = now.isBefore(start) ? start : now;
  final buckets = buildHourlyBuckets(start, safeNow);

  final maintenanceMlH = c.settings.maintenanceMode == MaintenanceMode.custom
      ? c.settings.customMaintenanceMlPerH
      : maintenance421MlPerHour(calcWeightKg);
  final surgicalMlH = c.settings.surgicalNeedMlKgH() * calcWeightKg;
  final bloodFactor = c.settings.bloodReplacementRatio().factor;
  final diurFactor = c.settings.diuresisRatio().factor;

  final baselineBloodLoss = c.baseline.bloodLossStartMl;
  final baselineOutput = c.baseline.urineStartMl + c.baseline.drainsStartTotal;

  final rows = <HourlyRow>[];

  for (final bucket in buckets) {
    final bucketEnd = bucket.end.isAfter(safeNow) ? safeNow : bucket.end;
    final bucketHours = bucketEnd.isAfter(bucket.start)
        ? bucketEnd.difference(bucket.start).inSeconds / 3600.0
        : 0.0;

    final inBucket = events.where(
      (event) =>
          !event.timestamp.isBefore(bucket.start) &&
          event.timestamp.isBefore(bucket.end) &&
          !event.timestamp.isAfter(safeNow),
    );

    final intakeHr = inBucket
        .where((event) => event.type == EventType.intake)
        .fold<int>(0, (sum, event) => sum + event.amountMl);
    final outputHr = inBucket
        .where((event) => event.type == EventType.output)
        .fold<int>(0, (sum, event) => sum + event.amountMl);
    final bloodHr = inBucket
        .where((event) => event.type == EventType.bloodLoss)
        .fold<int>(0, (sum, event) => sum + event.amountMl);

    final targetMaintenance = (maintenanceMlH * bucketHours).round();
    final targetSurgical = (surgicalMlH * bucketHours).round();
    final targetBlood =
        ((bloodHr + (bucket.hourIndex == 0 ? baselineBloodLoss : 0)) *
                bloodFactor)
            .round();
    final targetDiuresis =
        ((outputHr + (bucket.hourIndex == 0 ? baselineOutput : 0)) * diurFactor)
            .round();
    final targetTotal =
        targetMaintenance + targetSurgical + targetBlood + targetDiuresis;

    rows.add(
      HourlyRow(
        hourIndex: bucket.hourIndex,
        label: '${bucket.hourIndex}-${bucket.hourIndex + 1} h',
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
