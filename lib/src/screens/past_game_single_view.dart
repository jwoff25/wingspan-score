import 'package:flutter/material.dart';
import 'package:wingspan_score/src/components/app_card.dart';
import 'package:wingspan_score/src/components/appbar.dart';
import 'package:wingspan_score/src/components/score_table.dart';
import 'package:wingspan_score/src/theme/app_colors.dart';
import 'package:wingspan_score/src/theme/app_theme.dart';

class PastGameSingleView extends StatelessWidget {
  const PastGameSingleView({
    super.key,
    required this.date,
    required this.gameType,
    required this.gameState,
  });

  static const routeName = '/sample_item';
  static const pageTitle = 'Game Results';

  final String date;
  final String gameType;
  final Map<String, List<int>> gameState;

  static const scoreItems = [
    'Birds',
    'Eggs',
    'Food',
    'Bonus',
    'Goals',
    'Tucked',
  ];

  int? _winnerIndex() {
    if (gameState.isEmpty) return null;
    int maxTotal = -1;
    int? winnerIdx;
    final entries = gameState.entries.toList();
    for (int i = 0; i < entries.length; i++) {
      final total = entries[i].value.reduce((a, b) => a + b);
      if (total > maxTotal) {
        maxTotal = total;
        winnerIdx = i;
      }
    }
    return winnerIdx;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final playerNames = gameState.keys.toList();
    final entries = gameState.entries.toList();
    final winnerIndex = _winnerIndex();
    final boardColor = AppColors.boardColor(gameType);

    return Scaffold(
      appBar: const WingspanAppBar(
        title: pageTitle,
        leading: BackButton(),
        actions: [],
      ),
      body: SingleChildScrollView(
        padding: AppTheme.pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppCard(
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      date,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: boardColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.flag, size: 16, color: boardColor),
                        const SizedBox(width: 4),
                        Text(
                          gameType,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: boardColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ScoreTable(
              playerNames: playerNames,
              scoreItems: scoreItems,
              winnerIndex: winnerIndex,
              buildScoreCell: (playerIndex, scoreIndex) {
                return Text(
                  entries[playerIndex].value[scoreIndex].toString(),
                );
              },
              buildTotalCell: (playerIndex) {
                return Text(
                  entries[playerIndex]
                      .value
                      .reduce((a, b) => a + b)
                      .toString(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
