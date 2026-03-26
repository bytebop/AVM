import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/utils/enums.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/fixed_header_table.dart';
import '../../../domain/models/derived/hourly_row.dart';
import '../../../domain/models/fluid_event.dart';

class HourlyTableCard extends StatelessWidget {
  final String maintenanceHeader;
  final String surgicalHeader;
  final String bloodHeader;
  final String diuresisHeader;
  final List<HourlyRow> rows;
  final DateTime baselineTime;
  final int baselineUrineMl;
  final int baselineBloodLossMl;
  final Map<String, int> baselineDrains;
  final List<FluidEvent> events;

  const HourlyTableCard({
    super.key,
    required this.maintenanceHeader,
    required this.surgicalHeader,
    required this.bloodHeader,
    required this.diuresisHeader,
    required this.rows,
    required this.baselineTime,
    required this.baselineUrineMl,
    required this.baselineBloodLossMl,
    required this.baselineDrains,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    final lang = L10n.langFromLocale(Localizations.localeOf(context));
    String t(String k) => L10n.tr(context, k, lang);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  t('hourly_overview'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Spacer(),
                IconButton(
                  tooltip: t('open_full_table'),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => _HourlyTableFullscreenPage(
                          maintenanceHeader: maintenanceHeader,
                          surgicalHeader: surgicalHeader,
                          bloodHeader: bloodHeader,
                          diuresisHeader: diuresisHeader,
                          rows: rows,
                          baselineTime: baselineTime,
                          baselineUrineMl: baselineUrineMl,
                          baselineBloodLossMl: baselineBloodLossMl,
                          baselineDrains: baselineDrains,
                          events: events,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.open_in_full),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _SectionBlock(
              title: t('baseline_at_start'),
              icon: Icons.flag_outlined,
              highlighted: true,
              child: _BaselineStartTable(
                baselineTime: baselineTime,
                baselineUrineMl: baselineUrineMl,
                baselineBloodLossMl: baselineBloodLossMl,
                baselineDrains: baselineDrains,
                events: events,
              ),
            ),
            const SizedBox(height: 12),
            _SectionBlock(
              title: t('hourly_table'),
              icon: Icons.table_chart_outlined,
              child: _HourlyDataTable(
                maintenanceHeader: maintenanceHeader,
                surgicalHeader: surgicalHeader,
                bloodHeader: bloodHeader,
                diuresisHeader: diuresisHeader,
                rows: rows,
                maxBodyHeight: 260,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionBlock extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  final bool highlighted;

  const _SectionBlock({
    required this.title,
    required this.icon,
    required this.child,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final backgroundColor =
        highlighted ? cs.primaryContainer.withValues(alpha: 0.28) : cs.surface;
    final borderColor =
        highlighted ? cs.primary.withValues(alpha: 0.18) : cs.outlineVariant;

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _BaselineStartTable extends StatelessWidget {
  final DateTime baselineTime;
  final int baselineUrineMl;
  final int baselineBloodLossMl;
  final Map<String, int> baselineDrains;
  final List<FluidEvent> events;

  const _BaselineStartTable({
    required this.baselineTime,
    required this.baselineUrineMl,
    required this.baselineBloodLossMl,
    required this.baselineDrains,
    required this.events,
  });

  int _currentUrineMl() {
    final delta = events
        .where(
          (event) =>
              event.type == EventType.output &&
              event.outputCategory == OutputCategory.urine,
        )
        .fold<int>(0, (sum, event) => sum + event.amountMl);
    return baselineUrineMl + delta;
  }

  int _currentBloodLossMl() {
    final delta = events
        .where((event) => event.type == EventType.bloodLoss)
        .fold<int>(0, (sum, event) => sum + event.amountMl);
    return baselineBloodLossMl + delta;
  }

  int _currentDrainMl(String drainId, int baselineMl) {
    final normalizedDrainId = drainId.trim();
    final delta = events
        .where(
          (event) =>
              event.type == EventType.output &&
              event.outputCategory == OutputCategory.drain &&
              (event.drainId ?? '').trim() == normalizedDrainId,
        )
        .fold<int>(0, (sum, event) => sum + event.amountMl);
    return baselineMl + delta;
  }

  String _deltaLabel(int deltaMl) {
    if (deltaMl == 0) return Fmt.ml(0);
    return '${deltaMl > 0 ? '+' : '-'}${Fmt.ml(deltaMl.abs())}';
  }

  @override
  Widget build(BuildContext context) {
    final lang = L10n.langFromLocale(Localizations.localeOf(context));
    String t(String k) => L10n.tr(context, k, lang);

    final entries = <_BaselineVolumeRow>[
      _BaselineVolumeRow(
        source: t('foley_catheter_urine'),
        startMl: baselineUrineMl,
        currentMl: _currentUrineMl(),
      ),
      _BaselineVolumeRow(
        source: t('blood_loss_baseline'),
        startMl: baselineBloodLossMl,
        currentMl: _currentBloodLossMl(),
      ),
      ...baselineDrains.entries.map(
        (entry) => _BaselineVolumeRow(
          source: '${t('drain')}: ${entry.key}',
          startMl: entry.value,
          currentMl: _currentDrainMl(entry.key, entry.value),
        ),
      ),
    ];

    return FixedHeaderTable(
      columns: [
        FixedHeaderColumn(
          label: t('baseline_time'),
          width: 130,
          alignRight: false,
        ),
        FixedHeaderColumn(label: t('source'), width: 220, alignRight: false),
        FixedHeaderColumn(label: t('start_volume'), width: 130),
        FixedHeaderColumn(label: t('current_volume'), width: 140),
        FixedHeaderColumn(label: t('difference'), width: 130),
      ],
      rows: [
        for (final entry in entries)
          [
            Fmt.hm(baselineTime),
            entry.source,
            Fmt.ml(entry.startMl),
            Fmt.ml(entry.currentMl),
            _deltaLabel(entry.currentMl - entry.startMl),
          ],
      ],
      maxBodyHeight: 220,
      bodyKey: const ValueKey('baseline_data_vertical_scroll'),
    );
  }
}

class _HourlyDataTable extends StatelessWidget {
  final String maintenanceHeader;
  final String surgicalHeader;
  final String bloodHeader;
  final String diuresisHeader;
  final List<HourlyRow> rows;
  final double maxBodyHeight;

  const _HourlyDataTable({
    required this.maintenanceHeader,
    required this.surgicalHeader,
    required this.bloodHeader,
    required this.diuresisHeader,
    required this.rows,
    required this.maxBodyHeight,
  });

  @override
  Widget build(BuildContext context) {
    final lang = L10n.langFromLocale(Localizations.localeOf(context));
    String t(String k) => L10n.tr(context, k, lang);
    return FixedHeaderTable(
      columns: [
        FixedHeaderColumn(label: t('hour'), width: 110, alignRight: false),
        FixedHeaderColumn(label: maintenanceHeader, width: 210),
        FixedHeaderColumn(label: surgicalHeader, width: 210),
        FixedHeaderColumn(label: bloodHeader, width: 210),
        FixedHeaderColumn(label: diuresisHeader, width: 210),
        FixedHeaderColumn(label: t('target_total'), width: 140),
        FixedHeaderColumn(label: t('actual_intake'), width: 140),
      ],
      rows: [
        for (final row in rows)
          [
            row.label,
            Fmt.ml(row.targetMaintenanceMl),
            Fmt.ml(row.targetSurgicalMl),
            Fmt.ml(row.targetBloodReplacementMl),
            Fmt.ml(row.targetDiuresisReplacementMl),
            Fmt.ml(row.targetTotalMl),
            Fmt.ml(row.actualIntakeMl),
          ],
      ],
      maxBodyHeight: maxBodyHeight,
      bodyKey: const ValueKey('hourly_data_vertical_scroll'),
    );
  }
}

class _HourlyTableFullscreenPage extends StatefulWidget {
  final String maintenanceHeader;
  final String surgicalHeader;
  final String bloodHeader;
  final String diuresisHeader;
  final List<HourlyRow> rows;
  final DateTime baselineTime;
  final int baselineUrineMl;
  final int baselineBloodLossMl;
  final Map<String, int> baselineDrains;
  final List<FluidEvent> events;

  const _HourlyTableFullscreenPage({
    required this.maintenanceHeader,
    required this.surgicalHeader,
    required this.bloodHeader,
    required this.diuresisHeader,
    required this.rows,
    required this.baselineTime,
    required this.baselineUrineMl,
    required this.baselineBloodLossMl,
    required this.baselineDrains,
    required this.events,
  });

  @override
  State<_HourlyTableFullscreenPage> createState() =>
      _HourlyTableFullscreenPageState();
}

class _HourlyTableFullscreenPageState
    extends State<_HourlyTableFullscreenPage> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = L10n.langFromLocale(Localizations.localeOf(context));
    String t(String k) => L10n.tr(context, k, lang);

    return Scaffold(
      appBar: AppBar(title: Text(t('hourly_table'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _SectionBlock(
            title: t('baseline_at_start'),
            icon: Icons.flag_outlined,
            highlighted: true,
            child: _BaselineStartTable(
              baselineTime: widget.baselineTime,
              baselineUrineMl: widget.baselineUrineMl,
              baselineBloodLossMl: widget.baselineBloodLossMl,
              baselineDrains: widget.baselineDrains,
              events: widget.events,
            ),
          ),
          const SizedBox(height: 12),
          _SectionBlock(
            title: t('hourly_table'),
            icon: Icons.table_chart_outlined,
            child: _HourlyDataTable(
              maintenanceHeader: widget.maintenanceHeader,
              surgicalHeader: widget.surgicalHeader,
              bloodHeader: widget.bloodHeader,
              diuresisHeader: widget.diuresisHeader,
              rows: widget.rows,
              maxBodyHeight: MediaQuery.sizeOf(context).height * 0.62,
            ),
          ),
        ],
      ),
    );
  }
}

class _BaselineVolumeRow {
  final String source;
  final int startMl;
  final int currentMl;

  const _BaselineVolumeRow({
    required this.source,
    required this.startMl,
    required this.currentMl,
  });
}
