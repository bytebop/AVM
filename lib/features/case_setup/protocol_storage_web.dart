import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'protocol_storage_models.dart';

const _savedProtocolsKey = 'anavol_saved_protocols_v1';
const _maxSavedProtocolEntries = 30;

Future<List<SavedProtocolEntry>> listSavedProtocolEntries() async {
  final prefs = await SharedPreferences.getInstance();
  final storedEntries = _loadStoredEntries(prefs);

  return storedEntries
      .map(
        (entry) => SavedProtocolEntry(
          id: entry['id']?.toString() ?? '',
          fileName: entry['fileName']?.toString() ?? 'protocol.json',
          modifiedAt:
              DateTime.tryParse(entry['modifiedAt']?.toString() ?? '') ??
              DateTime.now(),
          storageKind: ProtocolStorageKind.browserStorage,
        ),
      )
      .toList()
    ..sort((a, b) => b.modifiedAt.compareTo(a.modifiedAt));
}

Future<String> readSavedProtocolEntry(SavedProtocolEntry entry) async {
  final prefs = await SharedPreferences.getInstance();
  final storedEntries = _loadStoredEntries(prefs);

  for (final item in storedEntries) {
    if (item['id']?.toString() == entry.id) {
      return item['content']?.toString() ?? '';
    }
  }

  throw StateError('Saved protocol not found');
}

Future<SavedProtocolSaveResult> saveProtocolContent({
  required String suggestedFileName,
  required String content,
}) async {
  final prefs = await SharedPreferences.getInstance();
  final storedEntries = _loadStoredEntries(prefs);
  final now = DateTime.now();
  final nextEntry = <String, dynamic>{
    'id': 'protocol_${now.microsecondsSinceEpoch}',
    'fileName': suggestedFileName,
    'modifiedAt': now.toIso8601String(),
    'content': content,
  };

  final updatedEntries = [nextEntry, ...storedEntries];
  if (updatedEntries.length > _maxSavedProtocolEntries) {
    updatedEntries.removeRange(_maxSavedProtocolEntries, updatedEntries.length);
  }

  await prefs.setString(_savedProtocolsKey, jsonEncode(updatedEntries));

  return const SavedProtocolSaveResult(
    storageKind: ProtocolStorageKind.browserStorage,
  );
}

List<Map<String, dynamic>> _loadStoredEntries(SharedPreferences prefs) {
  final raw = prefs.getString(_savedProtocolsKey);
  if (raw == null || raw.isEmpty) return <Map<String, dynamic>>[];

  final decoded = jsonDecode(raw);
  if (decoded is! List) return <Map<String, dynamic>>[];

  return decoded
      .whereType<Map>()
      .map((entry) => Map<String, dynamic>.from(entry))
      .toList();
}
