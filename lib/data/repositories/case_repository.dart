import 'package:isar/isar.dart';

import '../../domain/models/case_model.dart';
import '../db/collections/case_entity.dart';
import '../db/mappers/case_mapper.dart';

class CaseRepository {
  final Isar isar;
  CaseRepository(this.isar);

  Future<CaseModel?> getLatestCase() async {
    final list = await isar.caseEntitys.where().sortByCreatedAtDesc().limit(1).findAll();
    if (list.isEmpty) return null;
    return toCaseModel(list.first);
  }

  Stream<CaseModel?> watchLatestCase() async* {
    final query = isar.caseEntitys.where().sortByCreatedAtDesc().limit(1).build();
    await for (final items in query.watch(fireImmediately: true)) {
      if (items.isEmpty) {
        yield null;
      } else {
        yield toCaseModel(items.first);
      }
    }
  }

  Future<CaseModel> createCase(CaseModel model) async {
    final entity = CaseEntity();
    applyCaseModel(entity, model);

    final id = await isar.writeTxn(() async => await isar.caseEntitys.put(entity));
    final stored = await isar.caseEntitys.get(id);
    return toCaseModel(stored!);
  }

  Future<void> updateCase(CaseModel model) async {
    final entity = await isar.caseEntitys.get(model.id);
    if (entity == null) return;

    applyCaseModel(entity, model);
    await isar.writeTxn(() async => await isar.caseEntitys.put(entity));
  }
}