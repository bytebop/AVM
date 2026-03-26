import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/case_model.dart';
import '../serialization/model_json.dart';
import 'case_repository.dart';

class SharedPrefsCaseRepository implements CaseRepository {
  static const _casesKey = 'anavol_cases_v1';
  static const _nextIdKey = 'anavol_cases_next_id_v1';

  final SharedPreferences prefs;
  final StreamController<void> _changes = StreamController<void>.broadcast();
  List<CaseModel> _cases;

  SharedPrefsCaseRepository(this.prefs) : _cases = _loadCases(prefs);

  @override
  Future<CaseModel?> getCaseById(int id) async => _findById(id);

  @override
  Stream<CaseModel?> watchCaseById(int id) async* {
    yield _findById(id);
    await for (final _ in _changes.stream) {
      yield _findById(id);
    }
  }

  @override
  Future<CaseModel?> getLatestCase() async {
    if (_cases.isEmpty) return null;
    return _sortedCases().first;
  }

  @override
  Stream<CaseModel?> watchLatestCase() async* {
    yield await getLatestCase();
    await for (final _ in _changes.stream) {
      yield await getLatestCase();
    }
  }

  @override
  Future<CaseModel> createCase(CaseModel model) async {
    final nextId = await _takeNextId();
    final stored = model.copyWith(id: nextId);
    _cases = [..._cases.where((existing) => existing.id != nextId), stored];
    await _persistCases();
    _notifyChange();
    return stored;
  }

  @override
  Future<void> updateCase(CaseModel model) async {
    final index = _cases.indexWhere((existing) => existing.id == model.id);
    if (index == -1) return;
    _cases[index] = model;
    await _persistCases();
    _notifyChange();
  }

  @override
  Future<void> clearAll() async {
    _cases = [];
    await prefs.remove(_casesKey);
    await prefs.setInt(_nextIdKey, 1);
    _notifyChange();
  }

  static List<CaseModel> _loadCases(SharedPreferences prefs) {
    final raw = prefs.getString(_casesKey);
    if (raw == null || raw.isEmpty) return <CaseModel>[];

    final decoded = jsonDecode(raw);
    if (decoded is! List) return <CaseModel>[];

    return decoded
        .whereType<Map>()
        .map((item) => caseModelFromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  CaseModel? _findById(int id) {
    for (final caseModel in _cases) {
      if (caseModel.id == id) return caseModel;
    }
    return null;
  }

  List<CaseModel> _sortedCases() {
    final items = [..._cases];
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  Future<int> _takeNextId() async {
    final nextId = prefs.getInt(_nextIdKey) ?? 1;
    await prefs.setInt(_nextIdKey, nextId + 1);
    return nextId;
  }

  Future<void> _persistCases() async {
    final payload = _sortedCases().map(caseModelToJson).toList();
    await prefs.setString(_casesKey, jsonEncode(payload));
  }

  void _notifyChange() {
    if (!_changes.isClosed) {
      _changes.add(null);
    }
  }
}
