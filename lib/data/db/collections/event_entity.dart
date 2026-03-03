import 'package:isar/isar.dart';
import '../../../core/utils/enums.dart';

part 'event_entity.g.dart';

@collection
class EventEntity {
  Id id = Isar.autoIncrement;

  @Index()
  late int caseId;

  late DateTime timestamp;

  @enumerated
  late EventType type;

  @enumerated
  IntakeCategory intakeCategory = IntakeCategory.unspecified;

  @enumerated
  OutputCategory outputCategory = OutputCategory.unspecified;

  @enumerated
  BloodLossMethod bloodLossMethod = BloodLossMethod.unspecified;

  String? drainId;



  late int amountMl;
  String? note;
}