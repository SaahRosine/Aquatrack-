enum ActiveScreen {
  overview,
  gain,
  loss,
  entries,
  profile,
  newProject,
  projectCreated,
  parameters,
  aiAssistant,
}

enum RecordType { gain, loss, feed, waterCheck, expense, sale }

class FarmRecord {
  final String id;
  final String title;
  final String subtitle;
  final String valueText;
  final RecordType type;

  FarmRecord({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.valueText,
    required this.type,
  });
}

class PondProject {
  final String id;
  final String name;
  final String farmType;
  final String species;
  final String cycle;
  final int openingStock;

  PondProject({
    required this.id,
    required this.name,
    required this.farmType,
    required this.species,
    required this.cycle,
    required this.openingStock,
  });
}