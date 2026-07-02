import 'package:flutter/material.dart';
import 'package:wingspan_score/src/components/app_button.dart';
import 'package:wingspan_score/src/components/app_card.dart';
import 'package:wingspan_score/src/components/app_dialog.dart';
import 'package:wingspan_score/src/components/appbar.dart';
import 'package:wingspan_score/src/screens/game_view.dart';
import 'package:wingspan_score/src/theme/app_colors.dart';
import 'package:wingspan_score/src/theme/app_theme.dart';

class GameSettingsView extends StatefulWidget {
  const GameSettingsView({super.key});

  @override
  State<GameSettingsView> createState() => _GameSettingsViewState();

  static const routeName = '/game_settings';
  static const title = 'Game Settings';
}

class _GameSettingsViewState extends State<GameSettingsView> {
  List<String> goalBoardOptions = ['Blue', 'Green', 'Duet'];
  String goalBoardType = 'Blue';
  TextEditingController inputController = TextEditingController();
  List<String> players = [];

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  void _startGame() {
    if (players.isEmpty) {
      AppDialog.showWarning(
        context,
        title: 'No Players',
        content: 'Please add at least one player.',
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameView(
          goalBoardType: goalBoardType,
          players: players,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: WingspanAppBar(
        title: GameSettingsView.title,
        leading: const BackButton(),
        actions: [
          TextButton(
            onPressed: _startGame,
            child: const Text('Start'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppTheme.pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppCard(
              title: 'Goal Board',
              child: SegmentedButton<String>(
                segments: goalBoardOptions.map((option) {
                  return ButtonSegment<String>(
                    value: option,
                    label: Text(option),
                    icon: Icon(
                      Icons.flag,
                      size: 18,
                      color: AppColors.boardColor(option),
                    ),
                  );
                }).toList(),
                selected: {goalBoardType},
                onSelectionChanged: (Set<String> selection) {
                  setState(() {
                    goalBoardType = selection.first;
                  });
                },
              ),
            ),
            AppCard(
              title: 'Add Player',
              child: Column(
                children: [
                  TextField(
                    controller: inputController,
                    decoration: const InputDecoration(
                      labelText: 'Player Name',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _addPlayer(),
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    label: 'Add Player',
                    icon: Icons.person_add,
                    isFullWidth: true,
                    onPressed: players.length >= 5 ? null : _addPlayer,
                  ),
                ],
              ),
            ),
            AppCard(
              title: 'Players (${players.length}/5)',
              child: players.isEmpty
                  ? Text(
                      'No players added yet',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.5,
                        ),
                      ),
                    )
                  : Column(
                      children: List.generate(players.length, (index) {
                        final name = players[index];
                        final avatarColor =
                            AppColors.avatarColors[index %
                                AppColors.avatarColors.length];
                        return Column(
                          children: [
                            ListTile(
                              leading: CircleAvatar(
                                backgroundColor: avatarColor,
                                child: Text(
                                  name.isNotEmpty
                                      ? name[0].toUpperCase()
                                      : '?',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              title: Text(
                                name,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            if (index < players.length - 1)
                              const Divider(height: 1),
                          ],
                        );
                      }),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _addPlayer() {
    if (inputController.text.isEmpty) {
      AppDialog.showWarning(
        context,
        title: 'Empty Name',
        content: 'Please enter a name.',
      );
      return;
    }
    if (players.length >= 5) {
      AppDialog.showWarning(
        context,
        title: 'Too Many Players',
        content: 'Please limit the number of players to 5.',
      );
      return;
    }
    setState(() {
      players.add(inputController.text);
      inputController.clear();
    });
  }
}
