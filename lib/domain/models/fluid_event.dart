import '../../core/utils/enums.dart';

class FluidEvent {
  final int id;
  final int caseId;
  final DateTime timestamp;
  final EventType type;

  final int amountMl;

  final IntakeCategory intakeCategory;
  final OutputCategory outputCategory;
  final BloodLossMethod bloodLossMethod;
  final String? drainId;


  final String? note;

  const FluidEvent({
    required this.id,
    required this.caseId,
    required this.timestamp,
    required this.type,
    required this.amountMl,
    this.intakeCategory = IntakeCategory.unspecified,
    this.outputCategory = OutputCategory.unspecified,
    this.drainId,
    this.bloodLossMethod = BloodLossMethod.unspecified,
    this.note,
  });
}