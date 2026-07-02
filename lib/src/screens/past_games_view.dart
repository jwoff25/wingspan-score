import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wingspan_score/src/components/appbar.dart';
import 'package:wingspan_score/src/components/empty_state.dart';
import 'package:wingspan_score/src/models/game_model.dart';
import 'package:wingspan_score/src/theme/app_colors.dart';
import 'package:wingspan_score/src/theme/app_theme.dart';

import '../settings/settings_view.dart';
import 'past_game_single_view.dart';

class PastGamesView extends StatelessWidget {
  const PastGamesView({
    super.key,
  });

  static const routeName = '/past_games';

  @override
  Widget build(BuildContext context) {
    List<GameModel> pastGames = getPastGames();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: WingspanAppBar(
        title: 'Past Games',
        leading: const BackButton(),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.restorablePushNamed(
                context,
                SettingsView.routeName,
              );
            },
          ),
        ],
      ),
      body: pastGames.isEmpty
          ? const EmptyState(
              icon: Icons.history,
              title: 'No games yet',
              subtitle: 'Finished games will appear here',
            )
          : ListView.builder(
              restorationId: 'sampleItemListView',
              padding: AppTheme.pagePadding,
              itemCount: pastGames.length,
              itemBuilder: (BuildContext context, int index) {
                final game = pastGames[index];
                final playerCount = game.gameState.length;
                final boardColor = AppColors.boardColor(game.gameType);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor:
                          theme.colorScheme.primary.withValues(alpha: 0.15),
                      child: Icon(
                        Icons.calendar_today,
                        color: theme.colorScheme.primary,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      game.date,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: boardColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              game.gameType,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: boardColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$playerCount player${playerCount == 1 ? '' : 's'}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    trailing: Icon(
                      Icons.chevron_right,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PastGameSingleView(
                            date: game.date,
                            gameType: game.gameType,
                            gameState: game.gameState,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

List<GameModel> getPastGames() {
  Box<GameModel> pastGamesBox = Hive.box<GameModel>('past_games');
  return pastGamesBox.values.toList();
}
