import '../../data/repositories/event_repository.dart';
import '../../domain/models/fluid_event.dart';
import '../../core/utils/enums.dart';

class EventsController {
  final EventRepository repo;
  EventsController(this.repo);

  Future<void> addIntake({
    required int caseId,
    required int amountMl,
    required IntakeCategory category,
    String? note,
  }) async {
    final e = FluidEvent(
      id: 0,
      caseId: caseId,
      timestamp: DateTime.now(),
      type: EventType.intake,
      amountMl: amountMl,
      intakeCategory: category,
      note: note,
    );
    await repo.addEvent(e);
  }

  Future<void> addOutput({
    required int caseId,
    required int amountMl,
    required OutputCategory category,
    String? drainId,
    String? note,
  }) async {
    final e = FluidEvent(
      id: 0,
      caseId: caseId,
      timestamp: DateTime.now(),
      type: EventType.output,
      amountMl: amountMl,
      outputCategory: category,
      drainId: drainId,
      note: note,
    );
    await repo.addEvent(e);
  }

  Future<void> addBloodLoss({
    required int caseId,
    required int amountMl,
    required BloodLossMethod method,
    String? note,
  }) async {
    final e = FluidEvent(
      id: 0,
      caseId: caseId,
      timestamp: DateTime.now(),
      type: EventType.bloodLoss,
      amountMl: amountMl,
      bloodLossMethod: method,
      note: note,
    );
    await repo.addEvent(e);
  }

  Future<void> deleteEvent(int id) async {
    await repo.deleteEvent(id);
  }
}