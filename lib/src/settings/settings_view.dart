import 'package:flutter/material.dart';
import 'package:wingspan_score/src/components/app_card.dart';
import 'package:wingspan_score/src/components/appbar.dart';
import 'package:wingspan_score/src/theme/app_theme.dart';

import 'settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key, required this.controller});

  static const routeName = '/settings';
  static const pageTitle = 'Settings';

  final SettingsController controller;

  IconData _iconForTheme(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const WingspanAppBar(
        title: pageTitle,
        leading: BackButton(),
        actions: [],
      ),
      body: Padding(
        padding: AppTheme.pagePadding,
        child: AppCard(
          title: 'Appearance',
          child: DropdownButtonFormField<ThemeMode>(
            value: controller.themeMode,
            onChanged: controller.updateThemeMode,
            decoration: const InputDecoration(
              labelText: 'Theme',
              prefixIcon: Icon(Icons.palette),
            ),
            items: const [
              DropdownMenuItem(
                value: ThemeMode.system,
                child: Text('System Theme'),
              ),
              DropdownMenuItem(
                value: ThemeMode.light,
                child: Text('Light Theme'),
              ),
              DropdownMenuItem(
                value: ThemeMode.dark,
                child: Text('Dark Theme'),
              ),
            ],
            selectedItemBuilder: (context) {
              return ThemeMode.values.map((mode) {
                return Row(
                  children: [
                    Icon(_iconForTheme(mode), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      switch (mode) {
                        ThemeMode.system => 'System Theme',
                        ThemeMode.light => 'Light Theme',
                        ThemeMode.dark => 'Dark Theme',
                      },
                      style: theme.textTheme.bodyLarge,
                    ),
                  ],
                );
              }).toList();
            },
          ),
        ),
      ),
    );
  }
}
