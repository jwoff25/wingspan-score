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
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const _HomeHeroIcon(),
                    const SizedBox(height: 28),
                    Text(
                      l10n.appTitle,
                      style: theme.textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colorScheme.primary,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.appSubtitle,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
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

class _HomeHeroIcon extends StatelessWidget {
  const _HomeHeroIcon();

  static const _iconAsset = 'assets/images/app_icon.png';
  static const _iconSize = 144.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.primary.withValues(alpha: 0.07),
            ),
          ),
          Container(
            width: 176,
            height: 176,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.tertiary.withValues(alpha: 0.18),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(36),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: 0.22),
                  blurRadius: 28,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: colorScheme.tertiary.withValues(alpha: 0.12),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(36),
              child: Image.asset(
                _iconAsset,
                width: _iconSize,
                height: _iconSize,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
