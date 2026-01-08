// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final void Function(String) onSelect;
  final String selected;

  const AppDrawer({
    required this.onSelect,
    required this.selected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          // topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 130,
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Music App',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          _drawerItem(context, Icons.explore, "Explore", "explore"),
          _drawerItem(context, Icons.search, "Search", "search"),
          Spacer(),
          const Divider(),
          _drawerItem(context, Icons.settings, "Settings", "settings"),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, IconData icon, String title, String key) {
    final bool isSelected = selected == key;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? Theme.of(context).colorScheme.primary : null,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: Theme.of(context).colorScheme.primary.withOpacity(0.08),
      onTap: () => onSelect(key),
    );
  }
}