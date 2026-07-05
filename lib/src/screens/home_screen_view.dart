import 'package:flutter/material.dart';
import 'package:wingspan_score/src/localization/app_localizations.dart';
import 'package:wingspan_score/src/components/app_button.dart';
import 'package:wingspan_score/src/components/appbar.dart';
import 'package:wingspan_score/src/screens/game_settings_view.dart';
import 'package:wingspan_score/src/screens/past_games_view.dart';
import 'package:wingspan_score/src/settings/settings_view.dart';
import 'package:wingspan_score/src/theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName = '/';
  static const title = 'Home';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: WingspanAppBar(
        title: l10n.appTitle,
        leading: const SizedBox.shrink(),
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
      body: SafeArea(
        child: Padding(
          padding: AppTheme.pagePadding,
          child: Column(
            children: [
              const Spacer(),
              Icon(
                Icons.egg_alt,
                size: 80,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.appTitle,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.appSubtitle,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              const Spacer(),
              AppButton(
                label: 'Start New Game',
                icon: Icons.play_arrow,
                isFullWidth: true,
                onPressed: () {
                  Navigator.restorablePushNamed(
                    context,
                    GameSettingsView.routeName,
                  );
                },
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'View Past Games',
                icon: Icons.history,
                variant: AppButtonVariant.secondary,
                isFullWidth: true,
                onPressed: () {
                  Navigator.restorablePushNamed(
                    context,
                    PastGamesView.routeName,
                  );
                },
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
