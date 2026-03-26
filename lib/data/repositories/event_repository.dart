import '../../domain/models/fluid_event.dart';

abstract class EventRepository {
  Stream<List<FluidEvent>> watchEvents(int caseId);

  Future<void> addEvent(FluidEvent event);

  Future<void> deleteEvent(int id);

  Future<List<FluidEvent>> getEventsForCase(int caseId);

  Future<void> clearAll();
}
