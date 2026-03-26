import 'dart:convert';

import '../../data/serialization/model_json.dart';
import '../../domain/models/case_model.dart';
import '../../domain/models/fluid_event.dart';

class SavedProtocolData {
  final CaseModel caseModel;
  final List<FluidEvent> events;

  const SavedProtocolData({required this.caseModel, required this.events});
}

Map<String, dynamic> encodeSavedProtocolPayload({
  required CaseModel caseModel,
  required List<FluidEvent> events,
}) {
  return {
    'meta': {
      'savedAt': DateTime.now().toIso8601String(),
      'app': 'Anesthesia Volume Manager',
    },
    'case': caseModelToJson(caseModel),
    'events': events.map(fluidEventToJson).toList(),
  };
}

String encodeSavedProtocolString({
  required CaseModel caseModel,
  required List<FluidEvent> events,
}) {
  return const JsonEncoder.withIndent(
    '  ',
  ).convert(encodeSavedProtocolPayload(caseModel: caseModel, events: events));
}

SavedProtocolData decodeSavedProtocolString(String raw) {
  final decoded = jsonDecode(raw);
  if (decoded is! Map) {
    throw const FormatException('Invalid protocol payload');
  }
  return decodeSavedProtocolPayload(Map<String, dynamic>.from(decoded));
}

SavedProtocolData decodeSavedProtocolPayload(Map<String, dynamic> payload) {
  final caseMap = mapFrom(payload['case']);
  if (caseMap.isEmpty) {
    throw const FormatException('Missing case payload');
  }

  final caseModel = caseModelFromJson(caseMap, preserveId: false);
  if (caseModel.patient.weightKg <= 0 || caseModel.patient.heightCm <= 0) {
    throw const FormatException('Invalid patient payload');
  }

  final rawEvents = payload['events'];
  final events = <FluidEvent>[
    if (rawEvents is List)
      for (final item in rawEvents)
        fluidEventFromJson(
          mapFrom(item),
          preserveId: false,
          preserveCaseId: false,
        ),
  ];

  return SavedProtocolData(caseModel: caseModel, events: events);
}

FluidEvent copyEventToCase(FluidEvent event, int caseId) {
  return FluidEvent(
    id: 0,
    caseId: caseId,
    timestamp: event.timestamp,
    type: event.type,
    amountMl: event.amountMl,
    intakeCategory: event.intakeCategory,
    outputCategory: event.outputCategory,
    bloodLossMethod: event.bloodLossMethod,
    drainId: event.drainId,
    note: event.note,
  );
}
