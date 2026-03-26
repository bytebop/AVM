import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/db/isar_db.dart';
import 'data/repositories/isar_case_repository.dart';
import 'data/repositories/isar_event_repository.dart';
import 'state/providers.dart';

Future<List<Override>> buildAppOverrides() async {
  final isar = await IsarDb.open();

  return [
    caseRepositoryProvider.overrideWithValue(IsarCaseRepository(isar)),
    eventRepositoryProvider.overrideWithValue(IsarEventRepository(isar)),
  ];
}
