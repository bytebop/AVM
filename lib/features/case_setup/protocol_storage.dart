import 'protocol_storage_models.dart';
import 'protocol_storage_native.dart'
    if (dart.library.html) 'protocol_storage_web.dart'
    as impl;

Future<List<SavedProtocolEntry>> listSavedProtocolEntries() =>
    impl.listSavedProtocolEntries();

Future<String> readSavedProtocolEntry(SavedProtocolEntry entry) =>
    impl.readSavedProtocolEntry(entry);

Future<SavedProtocolSaveResult> saveProtocolContent({
  required String suggestedFileName,
  required String content,
}) {
  return impl.saveProtocolContent(
    suggestedFileName: suggestedFileName,
    content: content,
  );
}
