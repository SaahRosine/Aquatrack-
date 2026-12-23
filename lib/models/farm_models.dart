class DailyEntry {
  final String id;
  final DateTime date;
  final int fishAdded;
  final int fishSold;
  final int fishDead;
  final double feedKgBought;
  final double phLevel;
  final double temperatureC;
  final double dailyGain;
  final double dailyLoss;
  final String note;

  DailyEntry({
    required this.id,
    required this.date,
    this.fishAdded = 0,
    this.fishSold = 0,
    this.fishDead = 0,
    this.feedKgBought = 0,
    this.phLevel = 7.0,
    this.temperatureC = 26.0,
    this.dailyGain = 0,
    this.dailyLoss = 0,
    this.note = '',
  });
}

class FarmProject {
  final String id;
  final String name;
  final String location;
  final String species;
  final DateTime startDate;
  final int initialFishCount;
  final double targetPh;
  final double targetTempC;
  final String notes;
  bool isArchived;
  final List<DailyEntry> entries;

  FarmProject({
    required this.id,
    required this.name,
    required this.location,
    required this.species,
    required this.startDate,
    required this.initialFishCount,
    this.targetPh = 7.2,
    this.targetTempC = 26.5,
    this.notes = '',
    this.isArchived = false,
    List<DailyEntry>? entries,
  }) : entries = entries ?? [];

  double get totalGain => entries.fold(0, (s, e) => s + e.dailyGain);
  double get totalLoss => entries.fold(0, (s, e) => s + e.dailyLoss);
  double get netProfit => totalGain - totalLoss;
  int get totalDead => entries.fold(0, (s, e) => s + e.fishDead);
  int get totalSold => entries.fold(0, (s, e) => s + e.fishSold);
  int get totalAdded => entries.fold(0, (s, e) => s + e.fishAdded);
  int get currentFishCount => initialFishCount + totalAdded - totalSold - totalDead;
}

class UserProfile {
  String fullName;
  String farmName;
  String email;
  String phone;
  String location;
  String? avatarPath;

  UserProfile({
    this.fullName = '',
    this.farmName = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.avatarPath,
  });

  bool get isCreated => fullName.trim().isNotEmpty;
}