import 'dart:convert';

import 'package:anesthesia_volume_manager/core/utils/enums.dart';
import 'package:anesthesia_volume_manager/data/repositories/shared_prefs_case_repository.dart';
import 'package:anesthesia_volume_manager/data/repositories/shared_prefs_event_repository.dart';
import 'package:anesthesia_volume_manager/domain/calculations/derive_chart.dart';
import 'package:anesthesia_volume_manager/domain/calculations/derive_hourly.dart';
import 'package:anesthesia_volume_manager/domain/models/case_baseline.dart';
import 'package:anesthesia_volume_manager/domain/models/case_model.dart';
import 'package:anesthesia_volume_manager/domain/models/case_settings.dart';
import 'package:anesthesia_volume_manager/domain/models/fluid_event.dart';
import 'package:anesthesia_volume_manager/domain/models/derived/hourly_row.dart';
import 'package:anesthesia_volume_manager/domain/models/patient_profile.dart';
import 'package:anesthesia_volume_manager/features/case_setup/protocol_io.dart';
import 'package:anesthesia_volume_manager/features/volume/widgets/hourly_table.dart';
import 'package:anesthesia_volume_manager/features/volume/widgets/time_log_table.dart';
import 'package:anesthesia_volume_manager/features/volume/widgets/volume_change_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('saved protocol JSON can be decoded into case and events', () {
    final raw = jsonEncode({
      'case': {
        'createdAt': '2026-03-25T08:00:00.000',
        'startTime': '2026-03-25T08:05:00.000',
        'manualStartOffsetSeconds': 120,
        'patient': {
          'weightKg': 72.5,
          'heightCm': 178,
          'sex': 'male',
          'calcWeightMode': 'adjusted',
        },
        'settings': {
          'maintenanceMode': 'custom',
          'customMaintenanceMlPerH': 110,
          'surgicalNeedMode': 'custom',
          'surgicalNeedSliderMlKgH': 2.0,
          'surgicalNeedCustomMlKgH': 2.5,
          'bloodReplacementMode': 'custom',
          'bloodReplacementPreset': 'twoToOne',
          'bloodReplacementCustom': {'x': 1, 'y': 1},
          'diuresisMode': 'preset',
          'diuresisPreset': {'x': 2, 'y': 1},
          'diuresisCustom': {'x': 3, 'y': 1},
        },
        'baseline': {
          'urineStartMl': 40,
          'bloodLossStartMl': 20,
          'drainsStartMlById': {'A': 15},
        },
      },
      'events': [
        {
          'id': 1,
          'caseId': 99,
          'timestamp': '2026-03-25T08:10:00.000',
          'type': 'output',
          'amountMl': 30,
          'intakeCategory': 'unspecified',
          'outputCategory': 'urine',
          'bloodLossMethod': 'unspecified',
          'drainId': null,
          'note': null,
        },
      ],
    });

    final decoded = decodeSavedProtocolString(raw);

    expect(decoded.caseModel.patient.weightKg, 72.5);
    expect(decoded.caseModel.patient.sex, Sex.male);
    expect(decoded.caseModel.patient.calcWeightMode, CalcWeightMode.adjusted);
    expect(decoded.caseModel.manualStartOffsetSeconds, 120);
    expect(decoded.caseModel.baseline.drainsStartMlById['A'], 15);
    expect(decoded.events, hasLength(1));
    expect(decoded.events.single.outputCategory, OutputCategory.urine);
    expect(copyEventToCase(decoded.events.single, 7).caseId, 7);
  });

  test(
    'hourly rows use blood and diuresis replacement only in the interval where they occur',
    () {
      final start = DateTime(2026, 3, 25, 8);
      final caseModel = CaseModel(
        id: 1,
        createdAt: start,
        startTime: start,
        manualStartOffsetSeconds: 0,
        patient: const PatientProfile(
          weightKg: 70,
          heightCm: 175,
          sex: Sex.male,
        ),
        settings: const CaseSettings(
          maintenanceMode: MaintenanceMode.custom,
          customMaintenanceMlPerH: 60,
          surgicalNeedMode: RateMode.custom,
          surgicalNeedCustomMlKgH: 30,
          diuresisMode: DiuresisMode.preset,
          diuresisPreset: RatioXY(1, 1),
        ),
        baseline: const CaseBaseline(urineStartMl: 20, bloodLossStartMl: 10),
      );
      final events = <FluidEvent>[
        FluidEvent(
          id: 1,
          caseId: 1,
          timestamp: start.add(const Duration(minutes: 20)),
          type: EventType.bloodLoss,
          amountMl: 20,
          bloodLossMethod: BloodLossMethod.estimated,
        ),
        FluidEvent(
          id: 2,
          caseId: 1,
          timestamp: start.add(const Duration(minutes: 15)),
          type: EventType.output,
          amountMl: 10,
          outputCategory: OutputCategory.urine,
        ),
        FluidEvent(
          id: 3,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 1, minutes: 10)),
          type: EventType.intake,
          amountMl: 100,
          intakeCategory: IntakeCategory.crystalloid,
        ),
        FluidEvent(
          id: 4,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 1, minutes: 30)),
          type: EventType.output,
          amountMl: 5,
          outputCategory: OutputCategory.urine,
        ),
        FluidEvent(
          id: 5,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 2, minutes: 10)),
          type: EventType.bloodLoss,
          amountMl: 30,
          bloodLossMethod: BloodLossMethod.estimated,
        ),
      ];

      final rows = deriveHourlyRows(
        c: caseModel,
        events: events,
        now: start.add(const Duration(hours: 2, minutes: 30)),
        calcWeightKg: 1,
      );

      expect(rows, hasLength(3));
      expect(rows[0].targetMaintenanceMl, 60);
      expect(rows[0].targetSurgicalMl, 30);
      expect(rows[0].targetBloodReplacementMl, 90);
      expect(rows[0].targetDiuresisReplacementMl, 30);
      expect(rows[0].targetTotalMl, 210);
      expect(rows[1].targetBloodReplacementMl, 0);
      expect(rows[1].targetDiuresisReplacementMl, 5);
      expect(rows[1].targetTotalMl, 95);
      expect(rows[1].actualIntakeMl, 100);
      expect(rows[2].targetMaintenanceMl, 30);
      expect(rows[2].targetSurgicalMl, 15);
      expect(rows[2].targetBloodReplacementMl, 90);
      expect(rows[2].targetDiuresisReplacementMl, 0);
      expect(rows[2].targetTotalMl, 135);
    },
  );

  test(
    'cumulative target series builds a dynamic curve instead of a simple two-point line',
    () {
      final start = DateTime(2026, 3, 25, 8);
      final caseModel = CaseModel(
        id: 1,
        createdAt: start,
        startTime: start,
        manualStartOffsetSeconds: 0,
        patient: const PatientProfile(
          weightKg: 70,
          heightCm: 175,
          sex: Sex.male,
        ),
        settings: const CaseSettings(
          maintenanceMode: MaintenanceMode.custom,
          customMaintenanceMlPerH: 60,
          surgicalNeedMode: RateMode.custom,
          surgicalNeedCustomMlKgH: 30,
          diuresisMode: DiuresisMode.preset,
          diuresisPreset: RatioXY(1, 1),
        ),
        baseline: const CaseBaseline(urineStartMl: 20, bloodLossStartMl: 10),
      );
      final events = <FluidEvent>[
        FluidEvent(
          id: 1,
          caseId: 1,
          timestamp: start.add(const Duration(minutes: 15)),
          type: EventType.output,
          amountMl: 10,
          outputCategory: OutputCategory.urine,
        ),
        FluidEvent(
          id: 2,
          caseId: 1,
          timestamp: start.add(const Duration(minutes: 20)),
          type: EventType.bloodLoss,
          amountMl: 20,
          bloodLossMethod: BloodLossMethod.estimated,
        ),
        FluidEvent(
          id: 3,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 1, minutes: 10)),
          type: EventType.intake,
          amountMl: 100,
          intakeCategory: IntakeCategory.crystalloid,
        ),
        FluidEvent(
          id: 4,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 1, minutes: 30)),
          type: EventType.output,
          amountMl: 5,
          outputCategory: OutputCategory.urine,
        ),
        FluidEvent(
          id: 5,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 2, minutes: 10)),
          type: EventType.bloodLoss,
          amountMl: 30,
          bloodLossMethod: BloodLossMethod.estimated,
        ),
      ];

      final series = deriveCumulativeSeries(
        c: caseModel,
        events: events,
        now: start.add(const Duration(hours: 2, minutes: 30)),
        calcWeightKg: 1,
      );

      expect(series.targetTotal.length, greaterThan(3));
      expect(series.targetTotal.first.tHours, 0);
      expect(series.targetTotal.first.value, closeTo(50, 0.001));
      expect(series.targetTotal.last.tHours, closeTo(2.5, 0.001));
      expect(series.targetTotal.last.value, closeTo(440, 0.001));
      expect(series.actualIntake.last.value, 100);
    },
  );

  test(
    'shared preferences repositories persist cases and events for web',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final caseRepo = SharedPrefsCaseRepository(prefs);
      final eventRepo = SharedPrefsEventRepository(prefs);
      final start = DateTime(2026, 3, 26, 8);

      final storedCase = await caseRepo.createCase(
        CaseModel(
          id: 0,
          createdAt: start,
          startTime: start,
          manualStartOffsetSeconds: 0,
          patient: const PatientProfile(
            weightKg: 68,
            heightCm: 170,
            sex: Sex.female,
          ),
          settings: const CaseSettings(),
          baseline: const CaseBaseline(urineStartMl: 25),
        ),
      );

      await eventRepo.addEvent(
        FluidEvent(
          id: 0,
          caseId: storedCase.id,
          timestamp: start.add(const Duration(minutes: 5)),
          type: EventType.intake,
          amountMl: 250,
          intakeCategory: IntakeCategory.crystalloid,
        ),
      );

      final restoredCaseRepo = SharedPrefsCaseRepository(prefs);
      final restoredEventRepo = SharedPrefsEventRepository(prefs);
      final restoredCase = await restoredCaseRepo.getLatestCase();
      final restoredEvents = await restoredEventRepo.getEventsForCase(
        storedCase.id,
      );

      expect(restoredCase, isNotNull);
      expect(restoredCase?.patient.weightKg, 68);
      expect(restoredCase?.baseline.urineStartMl, 25);
      expect(restoredEvents, hasLength(1));
      expect(restoredEvents.single.amountMl, 250);
      expect(restoredEvents.single.id, 1);
    },
  );

  testWidgets(
    'hourly change chart shows dynamic hour labels and consecutive comparisons',
    (WidgetTester tester) async {
      final start = DateTime(2026, 3, 25, 8);
      final now = start.add(const Duration(hours: 2, minutes: 30));
      final events = <FluidEvent>[
        FluidEvent(
          id: 1,
          caseId: 1,
          timestamp: start.add(const Duration(minutes: 10)),
          type: EventType.intake,
          amountMl: 100,
          intakeCategory: IntakeCategory.crystalloid,
        ),
        FluidEvent(
          id: 2,
          caseId: 1,
          timestamp: start.add(const Duration(minutes: 30)),
          type: EventType.output,
          amountMl: 40,
          outputCategory: OutputCategory.urine,
        ),
        FluidEvent(
          id: 3,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 1, minutes: 5)),
          type: EventType.intake,
          amountMl: 150,
          intakeCategory: IntakeCategory.crystalloid,
        ),
        FluidEvent(
          id: 4,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 1, minutes: 20)),
          type: EventType.bloodLoss,
          amountMl: 50,
          bloodLossMethod: BloodLossMethod.estimated,
        ),
        FluidEvent(
          id: 5,
          caseId: 1,
          timestamp: start.add(const Duration(hours: 2, minutes: 10)),
          type: EventType.output,
          amountMl: 20,
          outputCategory: OutputCategory.drain,
          drainId: 'A',
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          supportedLocales: const [Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            body: ListView(
              children: [
                VolumeChangeBreakdownCard(
                  events: events,
                  now: now,
                  startTime: start,
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Hourly change by category'), findsOneWidget);
      expect(find.text('Hour 0'), findsOneWidget);
      expect(find.text('Hour 1'), findsOneWidget);
      expect(find.text('Hour 2'), findsOneWidget);
      expect(find.text('Previous hour'), findsNothing);
      expect(find.text('Current hour'), findsNothing);
      expect(find.text('Hour 0 -> Hour 1'), findsOneWidget);
      expect(find.text('Hour 1 -> Hour 2'), findsOneWidget);
      expect(find.text('+50%'), findsOneWidget);
      expect(find.text('-100%'), findsAtLeastNWidgets(1));
    },
  );

  testWidgets(
    'hourly overview separates baseline and keeps table header visible on scroll',
    (WidgetTester tester) async {
      final start = DateTime(2026, 3, 25, 8);
      final baselineDrains = <String, int>{
        for (final drain in ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H']) drain: 10,
      };
      final rows = List<HourlyRow>.generate(
        12,
        (index) => HourlyRow(
          hourIndex: index,
          label: '$index-${index + 1} h',
          targetMaintenanceMl: 100 + index,
          targetSurgicalMl: 200 + index,
          targetBloodReplacementMl: 300 + index,
          targetDiuresisReplacementMl: 400 + index,
          targetTotalMl: 500 + index,
          actualIntakeMl: 600 + index,
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          supportedLocales: const [Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            body: ListView(
              children: [
                HourlyTableCard(
                  maintenanceHeader: 'Maint',
                  surgicalHeader: 'Surg',
                  bloodHeader: 'Blood',
                  diuresisHeader: 'Diur',
                  rows: rows,
                  baselineTime: start,
                  baselineUrineMl: 120,
                  baselineBloodLossMl: 50,
                  baselineDrains: baselineDrains,
                  events: <FluidEvent>[
                    FluidEvent(
                      id: 1,
                      caseId: 1,
                      timestamp: start.add(const Duration(minutes: 15)),
                      type: EventType.output,
                      amountMl: 30,
                      outputCategory: OutputCategory.urine,
                    ),
                    FluidEvent(
                      id: 2,
                      caseId: 1,
                      timestamp: start.add(const Duration(minutes: 20)),
                      type: EventType.bloodLoss,
                      amountMl: 20,
                      bloodLossMethod: BloodLossMethod.estimated,
                    ),
                    FluidEvent(
                      id: 3,
                      caseId: 1,
                      timestamp: start.add(const Duration(minutes: 25)),
                      type: EventType.output,
                      amountMl: 15,
                      outputCategory: OutputCategory.drain,
                      drainId: 'A',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.text('Current volume'), findsOneWidget);
      expect(find.text('Difference'), findsOneWidget);
      expect(find.text('Baseline at start'), findsOneWidget);
      expect(find.text('Hourly table'), findsOneWidget);
      expect(find.text('150 mL'), findsOneWidget);
      expect(find.text('70 mL'), findsOneWidget);
      expect(find.text('25 mL'), findsOneWidget);
      expect(find.text('+30 mL'), findsOneWidget);
      expect(find.text('+20 mL'), findsOneWidget);
      expect(find.text('+15 mL'), findsOneWidget);

      await tester.drag(
        find.byKey(const ValueKey('baseline_data_vertical_scroll')),
        const Offset(0, -800),
      );
      await tester.pumpAndSettle();

      expect(find.text('Baseline time'), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is Text && (widget.data?.contains('Drain: H') ?? false),
        ),
        findsOneWidget,
      );

      await tester.ensureVisible(
        find.byKey(const ValueKey('hourly_data_vertical_scroll')),
      );
      await tester.pumpAndSettle();

      await tester.drag(
        find.byKey(const ValueKey('hourly_data_vertical_scroll')),
        const Offset(0, -280),
      );
      await tester.pumpAndSettle();

      expect(find.text('Hour'), findsOneWidget);
      expect(find.text('10-11 h'), findsOneWidget);
    },
  );

  testWidgets('time log keeps the header visible while rows scroll', (
    WidgetTester tester,
  ) async {
    final start = DateTime(2026, 3, 25, 8);
    final events = List<FluidEvent>.generate(
      14,
      (index) => FluidEvent(
        id: index + 1,
        caseId: 1,
        timestamp: start.add(Duration(minutes: 5 * (index + 1))),
        type: index.isEven ? EventType.intake : EventType.output,
        amountMl: 20 + index,
        intakeCategory: IntakeCategory.crystalloid,
        outputCategory: index.isEven
            ? OutputCategory.unspecified
            : OutputCategory.urine,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: const [Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Scaffold(
          body: ListView(
            children: [
              TimeLogTableCard(
                baselineTime: start,
                baselineUrineMl: 120,
                baselineBloodLossMl: 50,
                baselineDrains: const {'A': 10},
                events: events,
              ),
            ],
          ),
        ),
      ),
    );

    await tester.drag(
      find.byKey(const ValueKey('time_log_vertical_scroll')),
      const Offset(0, -1200),
    );
    await tester.pumpAndSettle();

    expect(find.text('Time'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Text && (widget.data?.contains('9:10') ?? false),
      ),
      findsOneWidget,
    );
  });
}
