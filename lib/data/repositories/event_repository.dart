import 'package:isar/isar.dart';

import '../../domain/models/fluid_event.dart';
import '../db/collections/event_entity.dart';
import '../db/mappers/event_mapper.dart';

class EventRepository {
  final Isar isar;
  EventRepository(this.isar);

  Stream<List<FluidEvent>> watchEvents(int caseId) async* {
    final q = isar.eventEntitys.filter().caseIdEqualTo(caseId).sortByTimestamp().build();
    await for (final items in q.watch(fireImmediately: true)) {
      yield items.map(toFluidEvent).toList();
    }
  }

  Future<void> addEvent(FluidEvent event) async {
    final entity = fromFluidEvent(event);
    await isar.writeTxn(() async => await isar.eventEntitys.put(entity));
  }

  Future<void> deleteEvent(int id) async {
    await isar.writeTxn(() async => await isar.eventEntitys.delete(id));
  }
}