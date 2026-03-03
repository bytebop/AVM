import '../../core/utils/enums.dart';

double idealBodyWeightKg({required double heightCm, required Sex sex}) {
  final base = (sex == Sex.male) ? 50.0 : 45.5;
  final ibw = base + 0.9 * (heightCm - 152.0);
  return ibw.clamp(30.0, 250.0);
}

double adjustedBodyWeightKg({required double actual, required double ideal}) {
  return ideal + 0.4 * (actual - ideal);
}

double calculationWeightKg({
  required double actual,
  required double ideal,
  required CalcWeightMode mode,
}) {
  switch (mode) {
    case CalcWeightMode.actual:
      return actual;
    case CalcWeightMode.ideal:
      return ideal;
    case CalcWeightMode.adjusted:
      return adjustedBodyWeightKg(actual: actual, ideal: ideal);
  }
}