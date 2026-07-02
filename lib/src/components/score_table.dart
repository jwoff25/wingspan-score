import 'package:flutter/material.dart';
import 'package:wingspan_score/src/components/category_icon.dart';
import 'package:wingspan_score/src/components/column_header.dart';

/// Shared score table with horizontal scroll and Wingspan styling.
class ScoreTable extends StatelessWidget {
  const ScoreTable({
    super.key,
    required this.playerNames,
    required this.scoreItems,
    required this.buildScoreCell,
    required this.buildTotalCell,
    this.winnerIndex,
    this.cellWidth = 56.0,
    this.categoryColumnWidth = 120.0,
  });

  final List<String> playerNames;
  final List<String> scoreItems;
  final Widget Function(int playerIndex, int scoreIndex) buildScoreCell;
  final Widget Function(int playerIndex) buildTotalCell;
  final int? winnerIndex;
  final double cellWidth;
  final double categoryColumnWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        border: TableBorder.all(
          color: theme.dividerColor,
          borderRadius: BorderRadius.circular(8),
        ),
        columnSpacing: 16,
        headingRowHeight: 48,
        dataRowMinHeight: 48,
        dataRowMaxHeight: 56,
        columns: [
          DataColumn(
            label: SizedBox(
              width: categoryColumnWidth,
              child: const Text(''),
            ),
          ),
          ...List.generate(playerNames.length, (index) {
            return DataColumn(
              label: ColumnHeader(
                cellWidth: cellWidth,
                text: playerNames[index],
                isWinner: winnerIndex == index,
              ),
            );
          }),
        ],
        rows: [
          ...List.generate(scoreItems.length, (scoreIndex) {
            final isEven = scoreIndex.isEven;
            return DataRow(
              color: WidgetStateProperty.all(
                isEven
                    ? colorScheme.primary.withValues(alpha: 0.04)
                    : null,
              ),
              cells: [
                DataCell(
                  SizedBox(
                    width: categoryColumnWidth,
                    child: Row(
                      children: [
                        CategoryIcon(
                          category: scoreItems[scoreIndex],
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            scoreItems[scoreIndex],
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ...List.generate(playerNames.length, (playerIndex) {
                  return DataCell(
                    SizedBox(
                      width: cellWidth,
                      child: Center(
                        child: ClipRect(
                          child: buildScoreCell(playerIndex, scoreIndex),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            );
          }),
          DataRow(
            color: WidgetStateProperty.all(
              colorScheme.tertiary.withValues(alpha: 0.15),
            ),
            cells: [
              DataCell(
                SizedBox(
                  width: categoryColumnWidth,
                  child: Row(
                    children: [
                      CategoryIcon(
                        category: 'Total',
                        size: 18,
                        color: colorScheme.tertiary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Total',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colorScheme.tertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ...List.generate(playerNames.length, (playerIndex) {
                return DataCell(
                  SizedBox(
                    width: cellWidth,
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: DefaultTextStyle(
                          style: theme.textTheme.titleMedium!.copyWith(
                            fontWeight: FontWeight.w800,
                            color: winnerIndex == playerIndex
                                ? colorScheme.tertiary
                                : colorScheme.onSurface,
                          ),
                          child: buildTotalCell(playerIndex),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
