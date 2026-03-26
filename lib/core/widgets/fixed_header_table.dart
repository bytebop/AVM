import 'dart:math' as math;

import 'package:flutter/material.dart';

class FixedHeaderColumn {
  final String label;
  final double width;
  final bool alignRight;

  const FixedHeaderColumn({
    required this.label,
    required this.width,
    this.alignRight = true,
  });
}

class FixedHeaderTable extends StatelessWidget {
  final List<FixedHeaderColumn> columns;
  final List<List<String>> rows;
  final double maxBodyHeight;
  final Key? bodyKey;
  final double rowHeight;

  const FixedHeaderTable({
    super.key,
    required this.columns,
    required this.rows,
    required this.maxBodyHeight,
    this.bodyKey,
    this.rowHeight = 52,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final contentWidth = columns.fold<double>(
      0,
      (sum, column) => sum + column.width,
    );
    final tableWidth = contentWidth + 2;
    final bodyHeight = math.min(
      math.max(rowHeight, rows.length * rowHeight),
      maxBodyHeight,
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        width: tableWidth,
        decoration: BoxDecoration(
          border: Border.all(color: cs.outlineVariant),
          borderRadius: BorderRadius.circular(14),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            width: contentWidth,
            child: Column(
              children: [
                Container(
                  color: cs.surfaceContainerHighest,
                  child: Row(
                    children: [
                      for (final column in columns)
                        _FixedHeaderCell(
                          text: column.label,
                          width: column.width,
                          alignRight: column.alignRight,
                          header: true,
                        ),
                    ],
                  ),
                ),
                Divider(height: 1, color: cs.outlineVariant),
                SizedBox(
                  height: bodyHeight,
                  child: ListView.separated(
                    key: bodyKey,
                    padding: EdgeInsets.zero,
                    primary: false,
                    physics: const ClampingScrollPhysics(),
                    itemCount: rows.length,
                    separatorBuilder: (_, __) => Divider(
                      height: 1,
                      color: cs.outlineVariant.withValues(alpha: 0.45),
                    ),
                    itemBuilder: (context, index) {
                      final row = rows[index];
                      return ColoredBox(
                        color: index.isEven
                            ? cs.surface
                            : cs.surfaceContainerHighest
                                .withValues(alpha: 0.22),
                        child: Row(
                          children: [
                            for (int i = 0; i < columns.length; i++)
                              _FixedHeaderCell(
                                text: i < row.length ? row[i] : '',
                                width: columns[i].width,
                                alignRight: columns[i].alignRight,
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FixedHeaderCell extends StatelessWidget {
  final String text;
  final double width;
  final bool alignRight;
  final bool header;

  const _FixedHeaderCell({
    required this.text,
    required this.width,
    required this.alignRight,
    this.header = false,
  });

  @override
  Widget build(BuildContext context) {
    final alignment = alignRight ? Alignment.centerRight : Alignment.centerLeft;
    final textAlign = alignRight ? TextAlign.right : TextAlign.left;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: width,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: header ? 12 : 14,
        ),
        child: Align(
          alignment: alignment,
          child: Text(
            text,
            textAlign: textAlign,
            maxLines: header ? 3 : 1,
            overflow: TextOverflow.ellipsis,
            style: header ? textTheme.labelLarge : textTheme.bodyMedium,
          ),
        ),
      ),
    );
  }
}
