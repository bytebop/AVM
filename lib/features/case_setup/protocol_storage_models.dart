enum ProtocolStorageKind { fileSystem, browserStorage }

class SavedProtocolEntry {
  final String id;
  final String fileName;
  final DateTime modifiedAt;
  final ProtocolStorageKind storageKind;
  final String? location;

  const SavedProtocolEntry({
    required this.id,
    required this.fileName,
    required this.modifiedAt,
    required this.storageKind,
    this.location,
  });
}

class SavedProtocolSaveResult {
  final ProtocolStorageKind storageKind;
  final String? location;

  const SavedProtocolSaveResult({required this.storageKind, this.location});
}
