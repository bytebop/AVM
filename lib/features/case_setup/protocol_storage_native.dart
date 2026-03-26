import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'protocol_storage_models.dart';

Future<Directory> _protocolExportDirectory() async {
  final dir = await getApplicationDocumentsDirectory();
  return Directory(p.join(dir.path, 'anavol_exports'));
}

Future<List<SavedProtocolEntry>> listSavedProtocolEntries() async {
  final exportDir = await _protocolExportDirectory();
  if (!await exportDir.exists()) return const [];

  final entries =
      exportDir
          .listSync()
          .whereType<File>()
          .where((file) => p.extension(file.path).toLowerCase() == '.json')
          .map(
            (file) => SavedProtocolEntry(
              id: file.path,
              fileName: p.basename(file.path),
              modifiedAt: file.lastModifiedSync(),
              storageKind: ProtocolStorageKind.fileSystem,
              location: file.path,
            ),
          )
          .toList()
        ..sort((a, b) => b.modifiedAt.compareTo(a.modifiedAt));

  return entries;
}

Future<String> readSavedProtocolEntry(SavedProtocolEntry entry) {
  return File(entry.id).readAsString();
}

Future<SavedProtocolSaveResult> saveProtocolContent({
  required String suggestedFileName,
  required String content,
}) async {
  final exportDir = await _protocolExportDirectory();
  await exportDir.create(recursive: true);

  final file = File(p.join(exportDir.path, suggestedFileName));
  await file.writeAsString(content);

  return SavedProtocolSaveResult(
    storageKind: ProtocolStorageKind.fileSystem,
    location: file.path,
  );
}
