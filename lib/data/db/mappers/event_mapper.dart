import '../../../domain/models/fluid_event.dart';
import '../collections/event_entity.dart';

FluidEvent toFluidEvent(EventEntity e) {
  return FluidEvent(
    id: e.id,
    caseId: e.caseId,
    timestamp: e.timestamp,
    type: e.type,
    amountMl: e.amountMl,
    intakeCategory: e.intakeCategory,
    outputCategory: e.outputCategory,
    drainId: e.drainId,
    bloodLossMethod: e.bloodLossMethod,
    note: e.note,
  );
}

EventEntity fromFluidEvent(FluidEvent e) {
  return EventEntity()
    ..caseId = e.caseId
    ..timestamp = e.timestamp
    ..type = e.type
    ..amountMl = e.amountMl
    ..intakeCategory = e.intakeCategory
    ..outputCategory = e.outputCategory
    ..drainId = e.drainId
    ..bloodLossMethod = e.bloodLossMethod
    ..note = e.note;
}