import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../services/mock_farm_service.dart';

class EntriesScreen extends StatefulWidget {
  final MockFarmService service;
  const EntriesScreen({super.key, required this.service});

  @override
  State<EntriesScreen> createState() => _EntriesScreenState();
}

class _EntriesScreenState extends State<EntriesScreen> {
  String? _selectedProjectId;

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    final active = s.activeProjects;
    if (active.isEmpty) {
      return Center(child: Text(s.tr('No active projects. Tap + to create one.', 'Aucun projet actif. Appuyez sur + pour en créer un.')));
    }
    _selectedProjectId ??= active.first.id;
    final project = active.firstWhere((p) => p.id == _selectedProjectId, orElse: () => active.first);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DropdownButtonFormField<String>(
          initialValue: project.id,
          decoration: InputDecoration(labelText: s.tr('Select Project', 'Choisir un projet'), border: const OutlineInputBorder()),
          items: active.map((p) => DropdownMenuItem(value: p.id, child: Text(p.name))).toList(),
          onChanged: (v) => setState(() => _selectedProjectId = v),
        ),
        const SizedBox(height: 12),
        // Cumulative Daily Gain & Loss Widget
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.tr('Cumulative Progress', 'Progression cumulée'), style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('${s.tr('Fish Remaining', 'Poissons restants')}: ${project.currentFishCount} (${project.totalDead} dead, ${project.totalSold} sold, ${project.totalAdded} added)'),
                const SizedBox(height: 6),
                Text('${s.tr('Total Gain', 'Gains')}: +${project.totalGain.toStringAsFixed(0)} FCFA', style: const TextStyle(color: Colors.green)),
                Text('${s.tr('Total Loss', 'Pertes')}: -${project.totalLoss.toStringAsFixed(0)} FCFA', style: const TextStyle(color: Colors.red)),
                const Divider(),
                Text(
                  '${s.tr('Running Net Balance', 'Solde net actuel')}: ${project.netProfit.toStringAsFixed(0)} FCFA',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _addDailyEntryDialog(context, s, project),
                        icon: const Icon(Icons.add_rounded),
                        label: Text(s.tr('Add Daily Entry', 'Entrée du jour')),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () {
                        s.archiveProject(project.id);
                        setState(() => _selectedProjectId = null);
                      },
                      icon: const Icon(Icons.archive_outlined),
                      label: Text(s.tr('Archive', 'Archiver')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...project.entries.map(
          (e) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              title: Text('${e.date.day}/${e.date.month}/${e.date.year} • pH ${e.phLevel} • ${e.temperatureC}°C'),
              subtitle: Text('Added: ${e.fishAdded} | Sold: ${e.fishSold} | Dead: ${e.fishDead} | Feed: ${e.feedKgBought}kg'),
              trailing: Text(
                '+${e.dailyGain.toStringAsFixed(0)} / -${e.dailyLoss.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _addDailyEntryDialog(BuildContext context, MockFarmService s, FarmProject project) {
    final addedCtrl = TextEditingController(text: '0');
    final soldCtrl = TextEditingController(text: '0');
    final deadCtrl = TextEditingController(text: '0');
    final feedCtrl = TextEditingController(text: '0');
    final phCtrl = TextEditingController(text: project.targetPh.toString());
    final tempCtrl = TextEditingController(text: project.targetTempC.toString());
    final gainCtrl = TextEditingController(text: '0');
    final lossCtrl = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(s.tr('Log Daily Entry', 'Enregistrer le jour')),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: addedCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Fish Added / Bought', 'Poissons ajoutés'))),
              TextField(controller: soldCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Fish Sold', 'Poissons vendus'))),
              TextField(controller: deadCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Fish Dead', 'Poissons morts'))),
              TextField(controller: feedCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Feed Bought (kg)', 'Aliment acheté (kg)'))),
              TextField(controller: phCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Water pH')),
              TextField(controller: tempCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Water Temp (°C)')),
              TextField(controller: gainCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Daily Gain (FCFA)', 'Gain du jour (FCFA)'))),
              TextField(controller: lossCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Daily Loss (FCFA)', 'Perte du jour (FCFA)'))),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(s.tr('Cancel', 'Annuler'))),
          FilledButton(
            onPressed: () {
              s.addDailyEntry(
                project.id,
                DailyEntry(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  date: DateTime.now(),
                  fishAdded: int.tryParse(addedCtrl.text) ?? 0,
                  fishSold: int.tryParse(soldCtrl.text) ?? 0,
                  fishDead: int.tryParse(deadCtrl.text) ?? 0,
                  feedKgBought: double.tryParse(feedCtrl.text) ?? 0,
                  phLevel: double.tryParse(phCtrl.text) ?? project.targetPh,
                  temperatureC: double.tryParse(tempCtrl.text) ?? project.targetTempC,
                  dailyGain: double.tryParse(gainCtrl.text) ?? 0,
                  dailyLoss: double.tryParse(lossCtrl.text) ?? 0,
                ),
              );
              Navigator.pop(context);
            },
            child: Text(s.tr('Save', 'Enregistrer')),
          ),
        ],
      ),
    );
  }
}