import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/case_repository.dart';
import '../../domain/models/case_model.dart';
import '../../domain/models/patient_profile.dart';
import '../../domain/models/case_settings.dart';
import '../../domain/models/case_baseline.dart';
import '../../core/utils/enums.dart';

class ActiveCaseController extends StateNotifier<AsyncValue<int?>> {
  final CaseRepository repo;
  Future<void> _writeQueue = Future.value();

  ActiveCaseController(this.repo) : super(const AsyncValue.loading()) {
    _init();
  }

  Future<void> _init() async {
    final latest = await repo.getLatestCase();
    state = AsyncValue.data(latest?.id);
  }

  Future<CaseModel> createNewCase({
    required double weightKg,
    required double heightCm,
    required Sex sex,
  }) async {
    final now = DateTime.now();
    final model = CaseModel(
      id: 0,
      createdAt: now,
      startTime: now,
      manualStartOffsetSeconds: 0,
      patient: PatientProfile(weightKg: weightKg, heightCm: heightCm, sex: sex),
      settings: const CaseSettings(),
      baseline: const CaseBaseline(),
    );
    final stored = await repo.createCase(model);
    state = AsyncValue.data(stored.id);
    return stored;
  }

  Future<void> updateCase(CaseModel model) async {
    final nextWrite = _writeQueue.then((_) => repo.updateCase(model));
    _writeQueue = nextWrite.catchError((_) {});
    await nextWrite;
    if (state.valueOrNull != model.id) {
      state = AsyncValue.data(model.id);
    }
  }

  Future<void> updateCaseWith(
    CaseModel Function(CaseModel current) mutator,
  ) async {
    final nextWrite = _writeQueue.then((_) async {
      final activeId = state.valueOrNull;
      final current = activeId == null
          ? await repo.getLatestCase()
          : await repo.getCaseById(activeId);
      if (current == null) return;
      if (state.valueOrNull != current.id) {
        state = AsyncValue.data(current.id);
      }
      await repo.updateCase(mutator(current));
    });
    _writeQueue = nextWrite.catchError((_) {});
    await nextWrite;
  }

  void setActiveCaseId(int? caseId) {
    state = AsyncValue.data(caseId);
  }
}
