import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wingspan_score/src/components/appbar.dart';
import 'package:wingspan_score/src/components/score_table.dart';
import 'package:wingspan_score/src/models/game_model.dart';
import 'package:wingspan_score/src/screens/home_screen_view.dart';
import 'package:wingspan_score/src/theme/app_theme.dart';

class GameView extends StatefulWidget {
  const GameView({
    super.key,
    required this.goalBoardType,
    required this.players,
  });

  static const routeName = '/game';
  static const title = 'Wingspan';

  final String goalBoardType;
  final List<String> players;

  @override
  State<GameView> createState() => _GameViewState();
}

class _GameViewState extends State<GameView> {
  static const scoreItems = [
    'Birds',
    'Eggs',
    'Food',
    'Bonus',
    'Goals',
    'Tucked',
  ];
  List<List<int>> scores =
      List.generate(5, (index) => List.filled(scoreItems.length, 0));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: WingspanAppBar(
        title: GameView.title,
        leading: const BackButton(),
        actions: [
          TextButton(
            onPressed: () {
              Map<String, List<int>> gameState = {};
              for (int i = 0; i < widget.players.length; i++) {
                gameState[widget.players[i]] = scores[i];
              }
              saveGame(
                DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now()),
                widget.goalBoardType,
                gameState,
              );
              Navigator.restorablePushNamed(context, HomeScreen.routeName);
            },
            child: const Text('End Game'),
          ),
        ],
      ),
      body: Padding(
        padding: AppTheme.pagePadding,
        child: ScoreTable(
          playerNames: widget.players,
          scoreItems: scoreItems,
          buildScoreCell: (playerIndex, scoreIndex) {
            return SizedBox(
              width: 48,
              height: 40,
              child: TextField(
                maxLength: 3,
                maxLines: 1,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  counterText: '',
                  filled: true,
                  fillColor: theme.colorScheme.surfaceContainerHighest,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                  isDense: true,
                ),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                onChanged: (value) => setState(() {
                  scores[playerIndex][scoreIndex] = int.tryParse(value) ?? 0;
                }),
              ),
            );
          },
          buildTotalCell: (playerIndex) {
            return FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                scores[playerIndex].reduce((a, b) => a + b).toString(),
              ),
            );
          },
        ),
      ),
    );
  }
}

Future<void> saveGame(
  String date,
  String goalBoardType,
  Map<String, List<int>> gameState,
) async {
  Box<GameModel> pastGames = Hive.box<GameModel>('past_games');

  GameModel game = GameModel(date, goalBoardType, gameState);
  await pastGames.add(game);
}
