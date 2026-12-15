import '../models/farm_models.dart';

class FarmService {
  // Active pond data
  static PondProject activePond = PondProject(
    id: 'pond_north_03',
    name: 'Pond North',
    farmType: 'Freshwater pond',
    species: 'Tilapia',
    cycle: 'Cycle 03',
    openingStock: 500,
  );

  // Sample Gain records
  static List<FarmRecord> getGainRecords() => [
        FarmRecord(
          id: '1',
          title: 'Fingerlings stocked',
          subtitle: 'Jun 12 · Stocking',
          valueText: '+160',
          type: RecordType.gain,
        ),
        FarmRecord(
          id: '2',
          title: 'Nursery transfer',
          subtitle: 'Jun 8 · Transfer in',
          valueText: '+100',
          type: RecordType.gain,
        ),
        FarmRecord(
          id: '3',
          title: 'Nursery transfer',
          subtitle: 'Jun 3 · Transfer in',
          valueText: '+60',
          type: RecordType.gain,
        ),
      ];

  // Sample Loss records
  static List<FarmRecord> getLossRecords() => [
        FarmRecord(
          id: '4',
          title: 'Routine count',
          subtitle: 'Jun 13 · Mortality',
          valueText: '-8',
          type: RecordType.loss,
        ),
        FarmRecord(
          id: '5',
          title: 'Routine count',
          subtitle: 'Jun 9 · Mortality',
          valueText: '-10',
          type: RecordType.loss,
        ),
        FarmRecord(
          id: '6',
          title: 'Handling loss',
          subtitle: 'Jun 4 · Mortality',
          valueText: '-6',
          type: RecordType.loss,
        ),
      ];

  // Sample Daily Entries (Includes feed, water check, stock, and finance examples)
  static List<FarmRecord> getDailyEntries() => [
        FarmRecord(
          id: '7',
          title: 'Morning feed',
          subtitle: 'Jun 14 · 08:00 · Feeding',
          valueText: '12 kg',
          type: RecordType.feed,
        ),
        FarmRecord(
          id: '8',
          title: 'Water temperature',
          subtitle: 'Jun 14 · 07:30 · Water check',
          valueText: '27.4 °C',
          type: RecordType.waterCheck,
        ),
        FarmRecord(
          id: '9',
          title: 'Routine count',
          subtitle: 'Jun 13 · Mortality',
          valueText: '-8',
          type: RecordType.loss,
        ),
        FarmRecord(
          id: '10',
          title: 'Fingerlings stocked',
          subtitle: 'Jun 12 · Stocking',
          valueText: '+160',
          type: RecordType.gain,
        ),
      ];
}