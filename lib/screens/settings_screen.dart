import 'package:flutter/material.dart';
import '../main.dart'; // import to access themeNotifier directly
import '../services/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _clearLocalStorage(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    // Reset theme to light mode after clearing
    themeNotifier.value = ThemeMode.light;
    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All data cleared!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeNotifier, // direct access now
            builder: (context, currentMode, _) {
              bool isDarkMode = currentMode == ThemeMode.dark;
              return SwitchListTile(
                title: const Text('Dark Mode'),
                value: isDarkMode,
                onChanged: (bool value) async {
                  // Toggle themeNotifier
                  themeNotifier.value =
                      value ? ThemeMode.dark : ThemeMode.light;

                  // Save choice to local storage
                  await LocalStorageService.saveThemePreference(value);
                },
                secondary: const Icon(Icons.brightness_6),
              );
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: const Text('Clear All Data & Reset App'),
            leading: const Icon(Icons.delete_forever),
            onTap: () async {
              bool? confirm = await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Clear All Data & Reset App'),
                  content: const Text(
                      'This will remove all saved questions, statistics, and preferences. Are you sure?'),
                  actions: [
                    TextButton(
                      child: const Text('Cancel'),
                      onPressed: () => Navigator.pop(context, false),
                    ),
                    TextButton(
                      child: const Text('Confirm'),
                      onPressed: () => Navigator.pop(context, true),
                    ),
                  ],
                ),
              );

              if (confirm == true) {
                await _clearLocalStorage(context);
              }
            },
          ),
        ],
      ),
    );
  }
}
