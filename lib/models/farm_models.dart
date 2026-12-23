class DailyEntry {
  final String id;
  final DateTime date;
  final int fishAdded;
  final int fishSold;
  final int fishDead;
  final double feedKgBought;
  final double fishWeightGainKg;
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
    this.fishWeightGainKg = 0,
    this.phLevel = 7.0,
    this.temperatureC = 26.0,
    this.dailyGain = 0,
    this.dailyLoss = 0,
    this.note = '',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'fishAdded': fishAdded,
        'fishSold': fishSold,
        'fishDead': fishDead,
        'feedKgBought': feedKgBought,
        'fishWeightGainKg': fishWeightGainKg,
        'phLevel': phLevel,
        'temperatureC': temperatureC,
        'dailyGain': dailyGain,
        'dailyLoss': dailyLoss,
        'note': note,
      };

  factory DailyEntry.fromJson(Map<String, dynamic> json) => DailyEntry(
        id: json['id'],
        date: DateTime.parse(json['date']),
        fishAdded: json['fishAdded'] ?? 0,
        fishSold: json['fishSold'] ?? 0,
        fishDead: json['fishDead'] ?? 0,
        feedKgBought: (json['feedKgBought'] ?? 0).toDouble(),
        fishWeightGainKg: (json['fishWeightGainKg'] ?? 0).toDouble(),
        phLevel: (json['phLevel'] ?? 7.0).toDouble(),
        temperatureC: (json['temperatureC'] ?? 26.0).toDouble(),
        dailyGain: (json['dailyGain'] ?? 0).toDouble(),
        dailyLoss: (json['dailyLoss'] ?? 0).toDouble(),
        note: json['note'] ?? '',
      );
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

  double get totalFeedKg => entries.fold(0, (s, e) => s + e.feedKgBought);
  double get totalWeightGainKg => entries.fold(0, (s, e) => s + e.fishWeightGainKg);

  /// Feed Conversion Ratio (lower is better; 1.2–1.8 is typical for Tilapia)
  double? get fcr {
    if (totalWeightGainKg <= 0) return null;
    return totalFeedKg / totalWeightGainKg;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'location': location,
        'species': species,
        'startDate': startDate.toIso8601String(),
        'initialFishCount': initialFishCount,
        'targetPh': targetPh,
        'targetTempC': targetTempC,
        'notes': notes,
        'isArchived': isArchived,
        'entries': entries.map((e) => e.toJson()).toList(),
      };

  factory FarmProject.fromJson(Map<String, dynamic> json) => FarmProject(
        id: json['id'],
        name: json['name'],
        location: json['location'],
        species: json['species'],
        startDate: DateTime.parse(json['startDate']),
        initialFishCount: json['initialFishCount'] ?? 0,
        targetPh: (json['targetPh'] ?? 7.2).toDouble(),
        targetTempC: (json['targetTempC'] ?? 26.5).toDouble(),
        notes: json['notes'] ?? '',
        isArchived: json['isArchived'] ?? false,
        entries: (json['entries'] as List?)
                ?.map((e) => DailyEntry.fromJson(e))
                .toList() ??
            [],
      );
}

class UserProfile {
  String fullName;
  String farmName;
  String email;
  String phone;
  String location;
  String? avatarBase64;

  UserProfile({
    this.fullName = '',
    this.farmName = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.avatarBase64,
  });

  bool get isCreated => fullName.trim().isNotEmpty;

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'farmName': farmName,
        'email': email,
        'phone': phone,
        'location': location,
        'avatarBase64': avatarBase64,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        fullName: json['fullName'] ?? '',
        farmName: json['farmName'] ?? '',
        email: json['email'] ?? '',
        phone: json['phone'] ?? '',
        location: json['location'] ?? '',
        avatarBase64: json['avatarBase64'],
      );
}