import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../core/i18n/l10n.dart';
import '../data/repositories/case_repository.dart';
import '../data/repositories/event_repository.dart';

import 'controllers/active_case_controller.dart';
import 'controllers/events_controller.dart';
import 'controllers/ticker_controller.dart';
import 'controllers/language_controller.dart';

final isarProvider = Provider<Isar>((ref) => throw UnimplementedError());

final caseRepositoryProvider = Provider<CaseRepository>((ref) => CaseRepository(ref.watch(isarProvider)));
final eventRepositoryProvider = Provider<EventRepository>((ref) => EventRepository(ref.watch(isarProvider)));

final tickerProvider = StateNotifierProvider<TickerController, DateTime>((ref) => TickerController());

// Language
final languageControllerProvider = StateNotifierProvider<LanguageController, Locale>((ref) => LanguageController());
final languageProvider = Provider<Locale>((ref) => ref.watch(languageControllerProvider));
final appLangProvider = Provider<AppLang>((ref) => L10n.langFromLocale(ref.watch(languageControllerProvider)));

// Case
final activeCaseProvider = StateNotifierProvider<ActiveCaseController, AsyncValue<int?>>((ref) {
  return ActiveCaseController(ref.watch(caseRepositoryProvider));
});

final activeCaseStreamProvider = StreamProvider((ref) async* {
  final repo = ref.watch(caseRepositoryProvider);
  await for (final c in repo.watchLatestCase()) {
    yield c;
  }
});

final eventsProvider = StreamProvider.autoDispose((ref) async* {
  final caseId = ref.watch(activeCaseProvider).valueOrNull;
  if (caseId == null) {
    yield <dynamic>[];
    return;
  }
  final repo = ref.watch(eventRepositoryProvider);
  await for (final events in repo.watchEvents(caseId)) {
    yield events;
  }
});

final eventsControllerProvider = Provider<EventsController>((ref) {
  return EventsController(ref.watch(eventRepositoryProvider));
});