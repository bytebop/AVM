import '../../core/utils/enums.dart';
import '../../core/widgets/ratio_field.dart';

class RatioXY {
  final double x;
  final double y;
  const RatioXY(this.x, this.y);

  double get factor => y == 0 ? 0 : x / y;
  RatioValue toRatioValue() => RatioValue(x, y);

  String _part(double value) {
    final rounded = value.roundToDouble();
    if ((value - rounded).abs() < 0.0001) {
      return rounded.toInt().toString();
    }
    return value.toStringAsFixed(1);
  }

  String label() => "${_part(x)}:${_part(y)}";
}

class CaseSettings {
  final MaintenanceMode maintenanceMode;
  final double customMaintenanceMlPerH;

  final RateMode surgicalNeedMode;
  final double surgicalNeedSliderMlKgH; // 0.5–3.0
  final double surgicalNeedCustomMlKgH;

  final RatioMode bloodReplacementMode;
  final ReplacementPreset bloodReplacementPreset;
  final RatioXY bloodReplacementCustom;

  final DiuresisMode diuresisMode;
  final RatioXY diuresisPreset;
  final RatioXY diuresisCustom;

  final bool enableRunningInfusions;
  final bool enableCharts;

  const CaseSettings({
    this.maintenanceMode = MaintenanceMode.fourTwoOne,
    this.customMaintenanceMlPerH = 100,
    this.surgicalNeedMode = RateMode.slider,
    this.surgicalNeedSliderMlKgH = 2.0,
    this.surgicalNeedCustomMlKgH = 2.0,
    this.bloodReplacementMode = RatioMode.preset,
    this.bloodReplacementPreset = ReplacementPreset.threeToOne,
    this.bloodReplacementCustom = const RatioXY(3, 1),
    this.diuresisMode = DiuresisMode.none,
    this.diuresisPreset = const RatioXY(0, 1),
    this.diuresisCustom = const RatioXY(1, 1),
    this.enableRunningInfusions = false,
    this.enableCharts = true,
  });

  CaseSettings copyWith({
    MaintenanceMode? maintenanceMode,
    double? customMaintenanceMlPerH,
    RateMode? surgicalNeedMode,
    double? surgicalNeedSliderMlKgH,
    double? surgicalNeedCustomMlKgH,
    RatioMode? bloodReplacementMode,
    ReplacementPreset? bloodReplacementPreset,
    RatioXY? bloodReplacementCustom,
    DiuresisMode? diuresisMode,
    RatioXY? diuresisPreset,
    RatioXY? diuresisCustom,
    bool? enableRunningInfusions,
    bool? enableCharts,
  }) {
    return CaseSettings(
      maintenanceMode: maintenanceMode ?? this.maintenanceMode,
      customMaintenanceMlPerH: customMaintenanceMlPerH ?? this.customMaintenanceMlPerH,
      surgicalNeedMode: surgicalNeedMode ?? this.surgicalNeedMode,
      surgicalNeedSliderMlKgH: surgicalNeedSliderMlKgH ?? this.surgicalNeedSliderMlKgH,
      surgicalNeedCustomMlKgH: surgicalNeedCustomMlKgH ?? this.surgicalNeedCustomMlKgH,
      bloodReplacementMode: bloodReplacementMode ?? this.bloodReplacementMode,
      bloodReplacementPreset: bloodReplacementPreset ?? this.bloodReplacementPreset,
      bloodReplacementCustom: bloodReplacementCustom ?? this.bloodReplacementCustom,
      diuresisMode: diuresisMode ?? this.diuresisMode,
      diuresisPreset: diuresisPreset ?? this.diuresisPreset,
      diuresisCustom: diuresisCustom ?? this.diuresisCustom,
      enableRunningInfusions: enableRunningInfusions ?? this.enableRunningInfusions,
      enableCharts: enableCharts ?? this.enableCharts,
    );
  }

  double surgicalNeedMlKgH() => surgicalNeedMode == RateMode.custom ? surgicalNeedCustomMlKgH : surgicalNeedSliderMlKgH;

  RatioXY bloodReplacementRatio() {
    if (bloodReplacementMode == RatioMode.custom) return bloodReplacementCustom;
    switch (bloodReplacementPreset) {
      case ReplacementPreset.oneToOne:
        return const RatioXY(1, 1);
      case ReplacementPreset.twoToOne:
        return const RatioXY(2, 1);
      case ReplacementPreset.threeToOne:
        return const RatioXY(3, 1);
    }
  }

  RatioXY diuresisRatio() {
    if (diuresisMode == DiuresisMode.custom) return diuresisCustom;
    if (diuresisMode == DiuresisMode.preset) return diuresisPreset;
    return const RatioXY(0, 1);
  }

  String maintenanceHeader(double maintenanceMlH) {
    return maintenanceMode == MaintenanceMode.fourTwoOne
        ? "Maintenance (4:2:1: ${maintenanceMlH.toStringAsFixed(0)} mL/h)"
        : "Maintenance (custom: ${maintenanceMlH.toStringAsFixed(0)} mL/h)";
  }

  String surgicalHeader(double rate) {
    return surgicalNeedMode == RateMode.custom
        ? "Surgical need (custom: ${rate.toStringAsFixed(2)} mL/kg/h)"
        : "Surgical need (${rate.toStringAsFixed(2)} mL/kg/h)";
  }

  String bloodHeader() => "Blood loss replacement (${bloodReplacementRatio().label()})";

  String diuresisHeader() {
    if (diuresisMode == DiuresisMode.none) return "Diuresis replacement (0:1)";
    return "Diuresis replacement (${diuresisRatio().label()})";
  }
}
