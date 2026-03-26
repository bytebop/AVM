enum Sex { female, male }

enum CalcWeightMode { actual, ideal, adjusted }

enum MaintenanceMode { fourTwoOne, custom }

enum RateMode { slider, custom }

enum RatioMode { preset, custom }

enum ReplacementPreset { oneToOne, twoToOne, threeToOne }

enum DiuresisMode { none, preset, custom }

enum EventType { intake, output, bloodLoss, note }

enum IntakeCategory { unspecified, crystalloid, colloid, bloodProduct, medication, other }

enum OutputCategory { unspecified, urine, drain, gastric, other }

enum BloodLossMethod { unspecified, measured, estimated }

extension CalcWeightModeLabel on CalcWeightMode {
  String label() {
    switch (this) {
      case CalcWeightMode.actual:
        return 'Actual';
      case CalcWeightMode.ideal:
        return 'Ideal';
      case CalcWeightMode.adjusted:
        return 'Adjusted';
    }
  }
}

extension MaintenanceModeLabel on MaintenanceMode {
  String label() {
    switch (this) {
      case MaintenanceMode.fourTwoOne:
        return '4:2:1';
      case MaintenanceMode.custom:
        return 'Custom';
    }
  }
}

extension RatioModeLabel on RatioMode {
  String label() {
    switch (this) {
      case RatioMode.preset:
        return 'Preset';
      case RatioMode.custom:
        return 'Custom';
    }
  }
}

extension ReplacementPresetLabel on ReplacementPreset {
  String label() {
    switch (this) {
      case ReplacementPreset.oneToOne:
        return '1:1';
      case ReplacementPreset.twoToOne:
        return '2:1';
      case ReplacementPreset.threeToOne:
        return '3:1';
    }
  }
}

extension DiuresisModeLabel on DiuresisMode {
  String label() {
    switch (this) {
      case DiuresisMode.none:
        return 'None (0:1)';
      case DiuresisMode.preset:
        return 'Preset';
      case DiuresisMode.custom:
        return 'Custom';
    }
  }
}

extension IntakeCategoryLabel on IntakeCategory {
  String label() {
    switch (this) {
      case IntakeCategory.unspecified:
        return 'Unspecified';
      case IntakeCategory.crystalloid:
        return 'Crystalloid';
      case IntakeCategory.colloid:
        return 'Colloid';
      case IntakeCategory.bloodProduct:
        return 'Blood product';
      case IntakeCategory.medication:
        return 'Medication';
      case IntakeCategory.other:
        return 'Other';
    }
  }
}

extension OutputCategoryLabel on OutputCategory {
  String label() {
    switch (this) {
      case OutputCategory.unspecified:
        return 'Unspecified';
      case OutputCategory.urine:
        return 'Urine';
      case OutputCategory.drain:
        return 'Drain';
      case OutputCategory.gastric:
        return 'Gastric';
      case OutputCategory.other:
        return 'Other';
    }
  }
}

extension BloodLossMethodLabel on BloodLossMethod {
  String label() {
    switch (this) {
      case BloodLossMethod.unspecified:
        return 'Unspecified';
      case BloodLossMethod.measured:
        return 'Measured';
      case BloodLossMethod.estimated:
        return 'Estimated';
    }
  }
}
