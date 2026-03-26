import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/repositories/shared_prefs_case_repository.dart';
import 'data/repositories/shared_prefs_event_repository.dart';
import 'state/providers.dart';

Future<List<Override>> buildAppOverrides() async {
  final prefs = await SharedPreferences.getInstance();

  return [
    caseRepositoryProvider.overrideWithValue(SharedPrefsCaseRepository(prefs)),
    eventRepositoryProvider.overrideWithValue(
      SharedPrefsEventRepository(prefs),
    ),
  ];
}
