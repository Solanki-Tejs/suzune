import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';

import 'Provider/theme_provider.dart';

import 'pages/explore.dart';
import 'pages/setting.dart';
import 'widget/appdrawer.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeProvider())],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String currentScreen = "explore";

  Widget _getScreen() {
    switch (currentScreen) {
      case "settings":
        return const SettingsScreen();
      default:
        return const Explore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Music App",

      theme: FlexThemeData.light(scheme: theme.scheme, useMaterial3: true),

      darkTheme: FlexThemeData.dark(scheme: theme.scheme, useMaterial3: true),

      themeMode: theme.themeMode,

      home: Scaffold(
        appBar: AppBar(title: Text(currentScreen.toUpperCase())),
        drawer: Builder(
          builder: (context) {
            return AppDrawer(
              selected: currentScreen,
              onSelect: (route) {
                setState(() => currentScreen = route);
                Navigator.pop(context);
              },
            );
          },
        ),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _getScreen(),
        ),
      ),
    );
  }
}
