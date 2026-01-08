import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';

import '../Provider/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Theme Settings")),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: theme.themeMode == ThemeMode.dark,
            onChanged: (_) => theme.toggleTheme(),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: DropdownButtonFormField<FlexScheme>(
              value: theme.scheme,
              decoration: const InputDecoration(
                labelText: "Color Scheme",
                border: OutlineInputBorder(),
              ),
              items: FlexScheme.values.map((scheme) {
                return DropdownMenuItem(
                  value: scheme,
                  child: Text(scheme.name),
                );
              }).toList(),
              onChanged: (scheme) {
                if (scheme != null) theme.setScheme(scheme);
              },
            ),
          ),
        ],
      ),
    );
  }
}
