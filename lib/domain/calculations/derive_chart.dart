import '../../core/utils/enums.dart';
import '../models/case_model.dart';
import '../models/fluid_event.dart';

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
  required int targetTotalMl,
}) {
  final start = c.effectiveStartTime;
  double hoursOf(DateTime t) => t.difference(start).inSeconds / 3600.0;

  final sorted = [...events]..sort((a, b) => a.timestamp.compareTo(b.timestamp));

  int cumIn = 0;
  int cumOut = c.baseline.urineStartMl + c.baseline.drainsStartTotal;
  int cumBL = c.baseline.bloodLossStartMl;

  final actual = <SeriesPoint>[const SeriesPoint(0, 0)];
  final out = <SeriesPoint>[SeriesPoint(0, cumOut.toDouble())];
  final bl = <SeriesPoint>[SeriesPoint(0, cumBL.toDouble())];

  for (final e in sorted) {
    final t = hoursOf(e.timestamp).clamp(0.0, 99999.0);
    if (e.type == EventType.intake) cumIn += e.amountMl;
    if (e.type == EventType.output) cumOut += e.amountMl;
    if (e.type == EventType.bloodLoss) cumBL += e.amountMl;

    actual.add(SeriesPoint(t, cumIn.toDouble()));
    out.add(SeriesPoint(t, cumOut.toDouble()));
    bl.add(SeriesPoint(t, cumBL.toDouble()));
  }

  final nowT = hoursOf(now).clamp(0.0, 99999.0);
  if (actual.isEmpty || actual.last.tHours != nowT) {
    actual.add(SeriesPoint(nowT, cumIn.toDouble()));
    out.add(SeriesPoint(nowT, cumOut.toDouble()));
    bl.add(SeriesPoint(nowT, cumBL.toDouble()));
  }

  final target = <SeriesPoint>[
    const SeriesPoint(0, 0),
    SeriesPoint(nowT, targetTotalMl.toDouble()),
  ];

  return CumulativeSeries(
    targetTotal: target,
    actualIntake: actual,
    cumBloodLoss: bl,
    cumOutput: out,
  );
}