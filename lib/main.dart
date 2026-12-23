import 'package:flutter/material.dart';
import 'services/mock_farm_service.dart';
import 'theme/app_colors.dart';
import 'widgets/shared_widgets.dart';
import 'screens/home_screen.dart';
import 'screens/overview_screen.dart';
import 'screens/gain_loss_screens.dart';
import 'screens/entries_screen.dart';
import 'screens/new_project_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/parameters_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/ai_assistant_screen.dart';

void main() => runApp(const AquaTrackApp());

class AquaTrackApp extends StatefulWidget {
  const AquaTrackApp({super.key});

  @override
  State<AquaTrackApp> createState() => _AquaTrackAppState();
}

class _AquaTrackAppState extends State<AquaTrackApp> {
  final MockFarmService service = MockFarmService();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'AquaTrack',
          theme: AppColors.buildTheme(isDark: service.isDarkMode, accent: service.accent),
          home: MainShell(service: service),
        );
      },
    );
  }
}

class MainShell extends StatefulWidget {
  final MockFarmService service;
  const MainShell({super.key, required this.service});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    final pages = [
      HomeScreen(service: s),
      OverviewScreen(service: s),
      GainScreen(service: s),
      LossScreen(service: s),
      EntriesScreen(service: s),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            AquaTrackLogo(size: 32),
            SizedBox(width: 10),
            Text('AquaTrack', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: s.tr('All Projects', 'Tous les projets'),
            icon: const Icon(Icons.folder_open_rounded),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProjectsScreen(service: s)),
            ),
          ),
          IconButton(
            tooltip: s.tr('New Project', 'Nouveau Projet'),
            icon: const Icon(Icons.add_circle_outline_rounded),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => NewProjectScreen(service: s)),
            ),
          ),
          IconButton(
            tooltip: s.tr('Parameters', 'Paramètres'),
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ParametersScreen(service: s)),
            ),
          ),
          IconButton(
            tooltip: s.tr('Profile', 'Profil'),
            icon: const Icon(Icons.person_outline_rounded),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProfileScreen(service: s)),
            ),
          ),
        ],
      ),
      body: pages[_index],
      floatingActionButton: AiAssistantFab(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AiAssistantScreen(service: s)),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: s.tr('Home', 'Accueil'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard_rounded),
            label: s.tr('Overview', 'Aperçu'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.trending_up_rounded),
            label: s.tr('Gain', 'Gains'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.trending_down_rounded),
            label: s.tr('Loss', 'Pertes'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.receipt_long_outlined),
            selectedIcon: const Icon(Icons.receipt_long_rounded),
            label: s.tr('Entries', 'Entrées'),
          ),
        ],
      ),
    );
  }
}