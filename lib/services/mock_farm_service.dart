import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../theme/app_colors.dart';

class MockFarmService extends ChangeNotifier {
  bool isDarkMode = false;
  AppAccent accent = AppAccent.ocean;
  String language = 'English'; // 'English' or 'Français'
  bool notificationsEnabled = true;

  UserProfile profile = UserProfile();
  final List<String> events = [
    'Water pH check – Pond A (Tomorrow 07:00)',
    'Restock Tilapia feed – Friday',
  ];

  final List<FarmProject> projects = [
    FarmProject(
      id: 'p1',
      name: 'Pond A – Tilapia',
      location: 'Yaoundé, Mbankolo',
      species: 'Nile Tilapia',
      startDate: DateTime.now().subtract(const Duration(days: 30)),
      initialFishCount: 1200,
      targetPh: 7.2,
      targetTempC: 27.0,
      entries: [
        DailyEntry(
          id: 'e1',
          date: DateTime.now().subtract(const Duration(days: 2)),
          fishAdded: 50,
          fishDead: 4,
          feedKgBought: 15,
          phLevel: 7.1,
          temperatureC: 26.8,
          dailyGain: 45000,
          dailyLoss: 18000,
          note: 'Healthy feeding activity',
        ),
        DailyEntry(
          id: 'e2',
          date: DateTime.now().subtract(const Duration(days: 1)),
          fishSold: 80,
          fishDead: 2,
          feedKgBought: 10,
          phLevel: 7.3,
          temperatureC: 27.2,
          dailyGain: 95000,
          dailyLoss: 12000,
          note: 'Local market sale',
        ),
      ],
    ),
  ];

  List<FarmProject> get activeProjects => projects.where((p) => !p.isArchived).toList();
  List<FarmProject> get archivedProjects => projects.where((p) => p.isArchived).toList();

  double get totalGain => activeProjects.fold(0, (s, p) => s + p.totalGain);
  double get totalLoss => activeProjects.fold(0, (s, p) => s + p.totalLoss);
  double get netProfit => totalGain - totalLoss;

  String tr(String en, String fr) => language == 'Français' ? fr : en;

  void toggleDarkMode(bool value) {
    isDarkMode = value;
    notifyListeners();
  }

  void setAccent(AppAccent value) {
    accent = value;
    notifyListeners();
  }

  void setLanguage(String value) {
    language = value;
    notifyListeners();
  }

  void toggleNotifications(bool value) {
    notificationsEnabled = value;
    notifyListeners();
  }

  void saveProfile(UserProfile updated) {
    profile = updated;
    notifyListeners();
  }

  void addEvent(String event) {
    events.add(event);
    notifyListeners();
  }

  void addProject(FarmProject project) {
    projects.insert(0, project);
    notifyListeners();
  }

  void addDailyEntry(String projectId, DailyEntry entry) {
    final idx = projects.indexWhere((p) => p.id == projectId);
    if (idx != -1) {
      projects[idx].entries.insert(0, entry);
      notifyListeners();
    }
  }

  void archiveProject(String projectId) {
    final idx = projects.indexWhere((p) => p.id == projectId);
    if (idx != -1) {
      projects[idx].isArchived = true;
      notifyListeners();
    }
  }

  void restoreProject(String projectId) {
    final idx = projects.indexWhere((p) => p.id == projectId);
    if (idx != -1) {
      projects[idx].isArchived = false;
      notifyListeners();
    }
  }

  void updateProjectParameters(String projectId, double targetPh, double targetTempC) {
    final idx = projects.indexWhere((p) => p.id == projectId);
    if (idx != -1) {
      final old = projects[idx];
      projects[idx] = FarmProject(
        id: old.id,
        name: old.name,
        location: old.location,
        species: old.species,
        startDate: old.startDate,
        initialFishCount: old.initialFishCount,
        targetPh: targetPh,
        targetTempC: targetTempC,
        notes: old.notes,
        isArchived: old.isArchived,
        entries: old.entries,
      );
      notifyListeners();
    }
  }

  void deleteProjectPermanently(String projectId) {
    projects.removeWhere((p) => p.id == projectId);
    notifyListeners();
  }
}