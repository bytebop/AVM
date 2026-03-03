import 'package:flutter/material.dart';
import '../../../domain/models/derived/hourly_row.dart';
import '../../../core/utils/format.dart';

class HourlyTableCard extends StatelessWidget {
  final String maintenanceHeader;
  final String surgicalHeader;
  final String bloodHeader;
  final String diuresisHeader;
  final List<HourlyRow> rows;

  const HourlyTableCard({
    super.key,
    required this.maintenanceHeader,
    required this.surgicalHeader,
    required this.bloodHeader,
    required this.diuresisHeader,
    required this.rows,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: DataTable(
            columns: [
              const DataColumn(label: Text("Hour")),
              DataColumn(label: Text(maintenanceHeader)),
              DataColumn(label: Text(surgicalHeader)),
              DataColumn(label: Text(bloodHeader)),
              DataColumn(label: Text(diuresisHeader)),
              const DataColumn(label: Text("Target total")),
              const DataColumn(label: Text("Actual intake")),
            ],
            rows: rows
                .map(
                  (r) => DataRow(
                cells: [
                  DataCell(Text(r.label)),
                  DataCell(Text(Fmt.ml(r.targetMaintenanceMl))),
                  DataCell(Text(Fmt.ml(r.targetSurgicalMl))),
                  DataCell(Text(Fmt.ml(r.targetBloodReplacementMl))),
                  DataCell(Text(Fmt.ml(r.targetDiuresisReplacementMl))),
                  DataCell(Text(Fmt.ml(r.targetTotalMl))),
                  DataCell(Text(Fmt.ml(r.actualIntakeMl))),
                ],
              ),
            )
                .toList(),
          ),
        ),
      ),
    );
  }
}