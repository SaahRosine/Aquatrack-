import 'package:flutter/material.dart';
import '../services/mock_farm_service.dart';

class ParametersScreen extends StatelessWidget {
  final MockFarmService service;
  const ParametersScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final s = service;
    return Scaffold(
      appBar: AppBar(title: Text(s.tr('Parameters', 'Paramètres'))),
      body: ListenableBuilder(
        listenable: s,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: SwitchListTile(
                secondary: Icon(s.isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded),
                title: Text(s.tr('Dark Mode', 'Mode sombre')),
                subtitle: Text(s.isDarkMode ? s.tr('Dark theme active', 'Thème sombre actif') : s.tr('Light theme active', 'Thème clair actif')),
                value: s.isDarkMode,
                onChanged: s.toggleDarkMode,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: const Icon(Icons.language_rounded),
                title: Text(s.tr('Language', 'Langue')),
                trailing: DropdownButton<String>(
                  value: s.language,
                  underline: const SizedBox(),
                  items: const [
                    DropdownMenuItem(value: 'English', child: Text('English')),
                    DropdownMenuItem(value: 'Français', child: Text('Français')),
                  ],
                  onChanged: (v) {
                    if (v != null) s.setLanguage(v);
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: SwitchListTile(
                secondary: const Icon(Icons.notifications_active_outlined),
                title: Text(s.tr('Notifications', 'Notifications')),
                subtitle: Text(s.tr('Daily feeding & water check alerts', 'Alertes quotidiennes d’alimentation et d’eau')),
                value: s.notificationsEnabled,
                onChanged: s.toggleNotifications,
              ),
            ),
          ],
        ),
      ),
    );
  }
}