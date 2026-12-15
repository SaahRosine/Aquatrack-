import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../theme/app_colors.dart';
import 'ai_assistant_screen.dart';
import 'entries_screen.dart';
import 'new_project_screen.dart';
import 'overview_screen.dart';
import 'parameters_screen.dart';
import 'profile_screen.dart';
import 'stock_detail_screen.dart';

class AquaTrackShell extends StatefulWidget {
  const AquaTrackShell({super.key});

  @override
  State<AquaTrackShell> createState() => _AquaTrackShellState();
}

class _AquaTrackShellState extends State<AquaTrackShell> {
  ActiveScreen _currentScreen = ActiveScreen.overview;
  String _createdProjectName = 'Pond East';
  String _createdStockText = '500 Nile tilapia';

  void _navigateTo(ActiveScreen screen) {
    setState(() => _currentScreen = screen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildTopHeader(),
            _buildTabBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                child: _buildCurrentView(),
              ),
            ),
            _buildBottomAiBanner(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _navigateTo(ActiveScreen.overview),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.set_meal, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 10),
                const Text(
                  'AquaTrack',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
                ),
              ],
            ),
          ),
          const Spacer(),
          _topActionButton(
            icon: Icons.add,
            isPrimary: true,
            onTap: () => _navigateTo(ActiveScreen.newProject),
          ),
          const SizedBox(width: 8),
          _topActionButton(
            icon: Icons.tune,
            isActive: _currentScreen == ActiveScreen.parameters,
            onTap: () => _navigateTo(ActiveScreen.parameters),
          ),
          const SizedBox(width: 8),
          _topActionButton(
            icon: Icons.person_outline,
            isActive: _currentScreen == ActiveScreen.profile,
            onTap: () => _navigateTo(ActiveScreen.profile),
          ),
        ],
      ),
    );
  }

  Widget _topActionButton({
    required IconData icon,
    required VoidCallback onTap,
    bool isPrimary = false,
    bool isActive = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isPrimary
              ? AppColors.primaryBlue
              : isActive
                  ? AppColors.heroGradientStart
                  : AppColors.lightBlueBg.withOpacity(0.6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: isPrimary ? Colors.white : AppColors.primaryBlue, size: 20),
      ),
    );
  }

  Widget _buildTabBar() {
    final tabs = [
      ('Overview', ActiveScreen.overview),
      ('Gain', ActiveScreen.gain),
      ('Loss', ActiveScreen.loss),
      ('Entries', ActiveScreen.entries),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: tabs.map((tab) {
          final isSelected = _currentScreen == tab.$2;
          return GestureDetector(
            onTap: () => _navigateTo(tab.$2),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.lightBlueBg : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                tab.$1,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? AppColors.primaryBlue : AppColors.textMuted,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBottomAiBanner() {
    final isAiOpen = _currentScreen == ActiveScreen.aiAssistant;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
      child: InkWell(
        onTap: () => _navigateTo(ActiveScreen.aiAssistant),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.lightBlueBg.withOpacity(0.65),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AI assistant',
                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark),
                    ),
                    Text(
                      isAiOpen ? 'Sample conversation' : 'Ask about your fish farm',
                      style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              if (!isAiOpen) const Icon(Icons.arrow_forward, color: AppColors.primaryBlue, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentView() {
    switch (_currentScreen) {
      case ActiveScreen.overview:
        return OverviewScreen(onNavigate: _navigateTo);
      case ActiveScreen.gain:
        return const StockDetailScreen(isGain: true);
      case ActiveScreen.loss:
        return const StockDetailScreen(isGain: false);
      case ActiveScreen.entries:
        return const EntriesScreen();
      case ActiveScreen.profile:
        return ProfileScreen(onNavigate: _navigateTo);
      case ActiveScreen.newProject:
        return NewProjectScreen(
          onProjectCreated: (name, stockSummary) {
            setState(() {
              _createdProjectName = name;
              _createdStockText = stockSummary;
              _currentScreen = ActiveScreen.projectCreated;
            });
          },
        );
      case ActiveScreen.projectCreated:
        return ProjectCreatedScreen(
          projectName: _createdProjectName,
          stockSummary: _createdStockText,
          onNavigate: _navigateTo,
        );
      case ActiveScreen.parameters:
        return const ParametersScreen();
      case ActiveScreen.aiAssistant:
        return AiAssistantScreen(onNavigate: _navigateTo);
    }
  }
}