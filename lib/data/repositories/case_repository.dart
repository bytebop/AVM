import '../../domain/models/case_model.dart';

abstract class CaseRepository {
  Future<CaseModel?> getCaseById(int id);

  Stream<CaseModel?> watchCaseById(int id);

  Future<CaseModel?> getLatestCase();

  Stream<CaseModel?> watchLatestCase();

  Future<CaseModel> createCase(CaseModel model);

  Future<void> updateCase(CaseModel model);

  Future<void> clearAll();
}
