import '../../core/utils/enums.dart';
import '../models/case_model.dart';
import '../models/fluid_event.dart';
import 'maintenance.dart';

class SeriesPoint {
  final double tHours;
  final double value;
  const SeriesPoint(this.tHours, this.value);
}

class CumulativeSeries {
  final List<SeriesPoint> targetTotal;
  final List<SeriesPoint> actualIntake;
  final List<SeriesPoint> cumBloodLoss;
  final List<SeriesPoint> cumOutput;

  const CumulativeSeries({
    required this.targetTotal,
    required this.actualIntake,
    required this.cumBloodLoss,
    required this.cumOutput,
  });
}

CumulativeSeries deriveCumulativeSeries({
  required CaseModel c,
  required List<FluidEvent> events,
  required DateTime now,
  required double calcWeightKg,
}) {
  final start = c.effectiveStartTime;
  final safeNow = now.isBefore(start) ? start : now;
  double hoursOf(DateTime time) => time.difference(start).inSeconds / 3600.0;

  final sortedEvents = [
    for (final event in events)
      if (!event.timestamp.isBefore(start) && !event.timestamp.isAfter(safeNow))
        event,
  ]..sort((a, b) => a.timestamp.compareTo(b.timestamp));

  final maintenanceMlH = c.settings.maintenanceMode == MaintenanceMode.custom
      ? c.settings.customMaintenanceMlPerH
      : maintenance421MlPerHour(calcWeightKg);
  final surgicalMlH = c.settings.surgicalNeedMlKgH() * calcWeightKg;
  final bloodFactor = c.settings.bloodReplacementRatio().factor;
  final diurFactor = c.settings.diuresisRatio().factor;

  double currentTarget = (c.baseline.bloodLossStartMl * bloodFactor) +
      ((c.baseline.urineStartMl + c.baseline.drainsStartTotal) * diurFactor);
  int cumIn = 0;
  int cumOut = c.baseline.urineStartMl + c.baseline.drainsStartTotal;
  int cumBL = c.baseline.bloodLossStartMl;

  final actual = <SeriesPoint>[const SeriesPoint(0, 0)];
  final out = <SeriesPoint>[SeriesPoint(0, cumOut.toDouble())];
  final bl = <SeriesPoint>[SeriesPoint(0, cumBL.toDouble())];
  final target = <SeriesPoint>[SeriesPoint(0, currentTarget)];

  DateTime lastTime = start;

  for (final event in sortedEvents) {
    final tHours = hoursOf(event.timestamp);
    final deltaHours = event.timestamp.difference(lastTime).inSeconds / 3600.0;
    if (deltaHours > 0) {
      currentTarget += (maintenanceMlH + surgicalMlH) * deltaHours;
    }

    switch (event.type) {
      case EventType.intake:
        cumIn += event.amountMl;
        actual.add(SeriesPoint(tHours, cumIn.toDouble()));
        break;
      case EventType.output:
        cumOut += event.amountMl;
        out.add(SeriesPoint(tHours, cumOut.toDouble()));
        currentTarget += event.amountMl * diurFactor;
        break;
      case EventType.bloodLoss:
        cumBL += event.amountMl;
        bl.add(SeriesPoint(tHours, cumBL.toDouble()));
        currentTarget += event.amountMl * bloodFactor;
        break;
      case EventType.note:
        break;
    }

    target.add(SeriesPoint(tHours, currentTarget));
    lastTime = event.timestamp;
  }

  final nowT = hoursOf(safeNow);
  final finalDeltaHours = safeNow.difference(lastTime).inSeconds / 3600.0;
  if (finalDeltaHours > 0) {
    currentTarget += (maintenanceMlH + surgicalMlH) * finalDeltaHours;
  }

  if (actual.last.tHours != nowT) {
    actual.add(SeriesPoint(nowT, cumIn.toDouble()));
  }
  if (out.last.tHours != nowT) {
    out.add(SeriesPoint(nowT, cumOut.toDouble()));
  }
  if (bl.last.tHours != nowT) {
    bl.add(SeriesPoint(nowT, cumBL.toDouble()));
  }
  if (target.last.tHours != nowT || target.last.value != currentTarget) {
    target.add(SeriesPoint(nowT, currentTarget));
  }

  return CumulativeSeries(
    targetTotal: target,
    actualIntake: actual,
    cumBloodLoss: bl,
    cumOutput: out,
  );
}
