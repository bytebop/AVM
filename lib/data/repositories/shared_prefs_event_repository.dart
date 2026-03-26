import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/fluid_event.dart';
import '../serialization/model_json.dart';
import 'event_repository.dart';

class SharedPrefsEventRepository implements EventRepository {
  static const _eventsKey = 'anavol_events_v1';
  static const _nextIdKey = 'anavol_events_next_id_v1';

  final SharedPreferences prefs;
  final StreamController<void> _changes = StreamController<void>.broadcast();
  List<FluidEvent> _events;

  SharedPrefsEventRepository(this.prefs) : _events = _loadEvents(prefs);

  @override
  Stream<List<FluidEvent>> watchEvents(int caseId) async* {
    yield _eventsForCase(caseId);
    await for (final _ in _changes.stream) {
      yield _eventsForCase(caseId);
    }
  }

  @override
  Future<void> addEvent(FluidEvent event) async {
    final nextId = await _takeNextId();
    final stored = FluidEvent(
      id: nextId,
      caseId: event.caseId,
      timestamp: event.timestamp,
      type: event.type,
      amountMl: event.amountMl,
      intakeCategory: event.intakeCategory,
      outputCategory: event.outputCategory,
      drainId: event.drainId,
      bloodLossMethod: event.bloodLossMethod,
      note: event.note,
    );
    _events = [..._events, stored];
    await _persistEvents();
    _notifyChange();
  }

  @override
  Future<void> deleteEvent(int id) async {
    _events = _events.where((event) => event.id != id).toList();
    await _persistEvents();
    _notifyChange();
  }

  @override
  Future<List<FluidEvent>> getEventsForCase(int caseId) async {
    return _eventsForCase(caseId);
  }

  @override
  Future<void> clearAll() async {
    _events = [];
    await prefs.remove(_eventsKey);
    await prefs.setInt(_nextIdKey, 1);
    _notifyChange();
  }

  static List<FluidEvent> _loadEvents(SharedPreferences prefs) {
    final raw = prefs.getString(_eventsKey);
    if (raw == null || raw.isEmpty) return <FluidEvent>[];

    final decoded = jsonDecode(raw);
    if (decoded is! List) return <FluidEvent>[];

    return decoded
        .whereType<Map>()
        .map((item) => fluidEventFromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  List<FluidEvent> _eventsForCase(int caseId) {
    final items = _events.where((event) => event.caseId == caseId).toList();
    items.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return items;
  }

  Future<int> _takeNextId() async {
    final nextId = prefs.getInt(_nextIdKey) ?? 1;
    await prefs.setInt(_nextIdKey, nextId + 1);
    return nextId;
  }

  Future<void> _persistEvents() async {
    final payload = _events.map(fluidEventToJson).toList();
    await prefs.setString(_eventsKey, jsonEncode(payload));
  }

  void _notifyChange() {
    if (!_changes.isClosed) {
      _changes.add(null);
    }
  }
}
