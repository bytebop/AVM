import 'package:isar/isar.dart';

import '../../domain/models/fluid_event.dart';
import '../db/collections/event_entity.dart';
import '../db/mappers/event_mapper.dart';
import 'event_repository.dart';

class IsarEventRepository implements EventRepository {
  final Isar isar;

  IsarEventRepository(this.isar);

  @override
  Stream<List<FluidEvent>> watchEvents(int caseId) async* {
    final query = isar.eventEntitys
        .filter()
        .caseIdEqualTo(caseId)
        .sortByTimestamp()
        .build();
    await for (final items in query.watch(fireImmediately: true)) {
      yield items.map(toFluidEvent).toList();
    }
  }

  @override
  Future<void> addEvent(FluidEvent event) async {
    final entity = fromFluidEvent(event);
    await isar.writeTxn(() async => isar.eventEntitys.put(entity));
  }

  @override
  Future<void> deleteEvent(int id) async {
    await isar.writeTxn(() async => isar.eventEntitys.delete(id));
  }

  @override
  Future<List<FluidEvent>> getEventsForCase(int caseId) async {
    final items = await isar.eventEntitys
        .filter()
        .caseIdEqualTo(caseId)
        .sortByTimestamp()
        .findAll();
    return items.map(toFluidEvent).toList();
  }

  @override
  Future<void> clearAll() async {
    await isar.writeTxn(() async {
      await isar.eventEntitys.clear();
    });
  }
}
