import 'dart:io';

import 'package:isar/isar.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'collections/case_entity.dart';
import 'collections/event_entity.dart';

class IsarDb {
  static Future<Isar> open() async {
    final dir = await getApplicationDocumentsDirectory();
    final isarDir = p.join(dir.path, 'isar');
    await Directory(isarDir).create(recursive: true);

    return Isar.open(
      [
        CaseEntitySchema,
        EventEntitySchema,
      ],
      directory: isarDir,
      inspector: true,
    );
  }
}
