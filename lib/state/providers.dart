import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/i18n/l10n.dart';
import '../data/repositories/case_repository.dart';
import '../data/repositories/event_repository.dart';
import '../domain/models/fluid_event.dart';
import '../domain/models/case_model.dart';

import 'controllers/active_case_controller.dart';
import 'controllers/events_controller.dart';
import 'controllers/ticker_controller.dart';
import 'controllers/language_controller.dart';

final caseRepositoryProvider = Provider<CaseRepository>(
  (ref) => throw UnimplementedError(),
);
final eventRepositoryProvider = Provider<EventRepository>(
  (ref) => throw UnimplementedError(),
);

final tickerProvider = StateNotifierProvider<TickerController, DateTime>(
  (ref) => TickerController(),
);

// Language
final languageControllerProvider =
    StateNotifierProvider<LanguageController, Locale>(
      (ref) => LanguageController(),
    );
final languageProvider = Provider<Locale>(
  (ref) => ref.watch(languageControllerProvider),
);
final appLangProvider = Provider<AppLang>(
  (ref) => L10n.langFromLocale(ref.watch(languageControllerProvider)),
);

// Case
final activeCaseProvider =
    StateNotifierProvider<ActiveCaseController, AsyncValue<int?>>((ref) {
      return ActiveCaseController(ref.watch(caseRepositoryProvider));
    });

final activeCaseStreamProvider = StreamProvider<CaseModel?>((ref) async* {
  final repo = ref.watch(caseRepositoryProvider);
  final activeCaseId = ref.watch(
    activeCaseProvider.select((state) => state.valueOrNull),
  );

  if (activeCaseId == null) {
    yield null;
    return;
  }

  yield await repo.getCaseById(activeCaseId);
  await for (final c in repo.watchCaseById(activeCaseId)) {
    yield c;
  }
});

final eventsProvider = StreamProvider.autoDispose<List<FluidEvent>>((
  ref,
) async* {
  final caseId = ref.watch(activeCaseProvider).valueOrNull;
  if (caseId == null) {
    yield <FluidEvent>[];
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
