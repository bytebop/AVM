import '../../core/utils/enums.dart';
import '../models/case_model.dart';
import '../models/fluid_event.dart';
import '../models/derived/totals.dart';
import 'maintenance.dart';

Totals deriveTotals({
  required CaseModel c,
  required List<FluidEvent> events,
  required DateTime now,
  required double calcWeightKg,
}) {
  final intake = events.where((e) => e.type == EventType.intake).fold<int>(0, (a, b) => a + b.amountMl);
  final output = events.where((e) => e.type == EventType.output).fold<int>(0, (a, b) => a + b.amountMl);
  final bloodLoss = events.where((e) => e.type == EventType.bloodLoss).fold<int>(0, (a, b) => a + b.amountMl);

  final baselineOut = c.baseline.urineStartMl + c.baseline.drainsStartTotal;
  final baselineBL = c.baseline.bloodLossStartMl;

  final start = c.effectiveStartTime;
  final seconds = now.difference(start).inSeconds;
  final hours = seconds <= 0 ? 0.0 : seconds / 3600.0;

  final maintenanceMlH = c.settings.maintenanceMode == MaintenanceMode.custom
      ? c.settings.customMaintenanceMlPerH
      : maintenance421MlPerHour(calcWeightKg);

  final surgicalMlKgH = c.settings.surgicalNeedMlKgH();
  final surgicalMlH = surgicalMlKgH * calcWeightKg;

  final bloodFactor = c.settings.bloodReplacementRatio().factor;
  final diurFactor = c.settings.diuresisRatio().factor;

  final targetMaintenance = (maintenanceMlH * hours).round();
  final targetSurgical = (surgicalMlH * hours).round();
  final targetBlood = ((bloodLoss + baselineBL) * bloodFactor).round();
  final targetDiuresis = ((output + baselineOut) * diurFactor).round();
  final targetTotal = targetMaintenance + targetSurgical + targetBlood + targetDiuresis;

  final actualTotal = intake;
  final delta = actualTotal - targetTotal;

  return Totals(
    intakeTotalMl: intake,
    outputTotalMl: output,
    bloodLossTotalMl: bloodLoss,
    baselineOutputMl: baselineOut,
    baselineBloodLossMl: baselineBL,
    effectiveOutputMl: output + baselineOut,
    effectiveBloodLossMl: bloodLoss + baselineBL,
    maintenanceMlPerHour: maintenanceMlH,
    surgicalNeedMlKgH: surgicalMlKgH,
    bloodReplacementFactor: bloodFactor,
    diuresisReplacementFactor: diurFactor,
    hoursElapsed: hours,
    targetMaintenanceMl: targetMaintenance,
    targetSurgicalMl: targetSurgical,
    targetBloodReplacementMl: targetBlood,
    targetDiuresisReplacementMl: targetDiuresis,
    targetTotalMl: targetTotal,
    actualTotalMl: actualTotal,
    deltaMl: delta,
  );
}