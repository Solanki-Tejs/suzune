import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';

import '../Provider/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    const darkFriendlySchemes = [
      // FlexScheme.espresso,
      FlexScheme.material,
      FlexScheme.deepPurple,
      FlexScheme.bahamaBlue,
    ];

    return Scaffold(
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
              value: darkFriendlySchemes.contains(theme.scheme)
                  ? theme.scheme
                  : darkFriendlySchemes.first, // safety fallback

              decoration: const InputDecoration(
                labelText: "Color Scheme",
                border: OutlineInputBorder(),
              ),

              items: darkFriendlySchemes.map((scheme) {
                return DropdownMenuItem(
                  value: scheme,
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 6,
                        backgroundColor: FlexColorScheme.light(
                          scheme: scheme,
                        ).primary,
                      ),
                      const SizedBox(width: 10),
                      Text(scheme.name),
                    ],
                  ),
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
