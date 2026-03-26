import 'package:isar/isar.dart';

import '../../domain/models/case_model.dart';
import '../db/collections/case_entity.dart';
import '../db/mappers/case_mapper.dart';
import 'case_repository.dart';

class IsarCaseRepository implements CaseRepository {
  final Isar isar;

  IsarCaseRepository(this.isar);

  @override
  Future<CaseModel?> getCaseById(int id) async {
    final entity = await isar.caseEntitys.get(id);
    if (entity == null) return null;
    return toCaseModel(entity);
  }

  @override
  Stream<CaseModel?> watchCaseById(int id) {
    return isar.caseEntitys
        .watchObject(id, fireImmediately: true)
        .map((entity) => entity == null ? null : toCaseModel(entity));
  }

  @override
  Future<CaseModel?> getLatestCase() async {
    final list = await isar.caseEntitys
        .where()
        .sortByCreatedAtDesc()
        .limit(1)
        .findAll();
    if (list.isEmpty) return null;
    return toCaseModel(list.first);
  }

  @override
  Stream<CaseModel?> watchLatestCase() async* {
    final query = isar.caseEntitys
        .where()
        .sortByCreatedAtDesc()
        .limit(1)
        .build();
    final initialItems = await query.findAll();
    yield initialItems.isEmpty ? null : toCaseModel(initialItems.first);

    await for (final _ in query.watchLazy(fireImmediately: false)) {
      final items = await query.findAll();
      yield items.isEmpty ? null : toCaseModel(items.first);
    }
  }

  @override
  Future<CaseModel> createCase(CaseModel model) async {
    final entity = CaseEntity();
    applyCaseModel(entity, model);

    final id = await isar.writeTxn(() async => isar.caseEntitys.put(entity));
    final stored = await isar.caseEntitys.get(id);
    return toCaseModel(stored!);
  }

  @override
  Future<void> updateCase(CaseModel model) async {
    final entity = await isar.caseEntitys.get(model.id);
    if (entity == null) return;

    applyCaseModel(entity, model);
    await isar.writeTxn(() async => isar.caseEntitys.put(entity));
  }

  @override
  Future<void> clearAll() async {
    await isar.writeTxn(() async {
      await isar.caseEntitys.clear();
    });
  }
}
