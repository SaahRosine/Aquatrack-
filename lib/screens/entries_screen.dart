import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../services/mock_farm_service.dart';
import '../services/report_export_service.dart';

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
    final projects = s.activeProjects;

    if (projects.isEmpty) {
      return Center(
        child: Text(
          s.tr('No active projects yet.', 'Aucun projet actif pour le moment.'),
        ),
      );
    }

    _selectedProjectId ??= projects.first.id;
    final selectedProject = projects.firstWhere(
      (p) => p.id == _selectedProjectId,
      orElse: () => projects.first,
    );

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedProject.id,
                    decoration: InputDecoration(
                      labelText: s.tr('Select Pond / Project', 'Sélectionner un bassin'),
                      border: const OutlineInputBorder(),
                    ),
                    items: projects
                        .map(
                          (p) => DropdownMenuItem(
                            value: p.id,
                            child: Text(p.name),
                          ),
                        )
                        .toList(),
                    onChanged: (val) => setState(() => _selectedProjectId = val),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  icon: const Icon(Icons.ios_share_rounded),
                  tooltip: s.tr('Export Report', 'Exporter le rapport'),
                  onPressed: () => _showExportPicker(context, selectedProject),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _MiniMetric(
                      label: s.tr('Fish Count', 'Poissons'),
                      value: '${selectedProject.currentFishCount}',
                    ),
                    _MiniMetric(
                      label: s.tr('Feed (kg)', 'Aliment (kg)'),
                      value: selectedProject.totalFeedKg.toStringAsFixed(1),
                    ),
                    _MiniMetric(
                      label: s.tr('Gain (kg)', 'Gain (kg)'),
                      value: selectedProject.totalWeightGainKg.toStringAsFixed(1),
                    ),
                    _MiniMetric(
                      label: 'FCR',
                      value: selectedProject.fcr != null
                          ? selectedProject.fcr!.toStringAsFixed(2)
                          : '—',
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: selectedProject.entries.isEmpty
                ? Center(
                    child: Text(
                      s.tr(
                        'No daily entries logged yet.',
                        'Aucune entrée quotidienne enregistrée.',
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: selectedProject.entries.length,
                    itemBuilder: (context, index) {
                      final e = selectedProject.entries[index];
                      final net = e.dailyGain - e.dailyLoss;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.assignment_rounded),
                          ),
                          title: Text(
                            '${e.date.day}/${e.date.month}/${e.date.year} • ${e.feedKgBought.toStringAsFixed(1)} kg feed',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            'Gain: ${e.fishWeightGainKg.toStringAsFixed(1)} kg • '
                            'Dead: ${e.fishDead} • '
                            'pH: ${e.phLevel.toStringAsFixed(1)} • '
                            '${e.temperatureC.toStringAsFixed(1)}°C'
                            '${e.note.isNotEmpty ? '\n${e.note}' : ''}',
                          ),
                          isThreeLine: e.note.isNotEmpty,
                          trailing: Text(
                            '${net >= 0 ? '+' : ''}${net.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: net >= 0 ? Colors.green : Colors.red,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEntryDialog(context, selectedProject),
        icon: const Icon(Icons.add),
        label: Text(s.tr('Add Entry', 'Ajouter')),
      ),
    );
  }

  void _showExportPicker(BuildContext context, FarmProject project) {
    final s = widget.service;

    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                s.tr('Export Report Format', 'Format d\'exportation'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(project.name),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf_rounded, color: Colors.red),
              title: Text(s.tr('Export as PDF', 'Exporter en PDF')),
              subtitle: Text(
                s.tr('Printable summary for banks & loans', 'Résumé imprimable'),
              ),
              onTap: () {
                Navigator.pop(ctx);
                ReportExportService.exportProjectPdf(project);
              },
            ),
            ListTile(
              leading: const Icon(Icons.table_chart_rounded, color: Colors.green),
              title: Text(s.tr('Export as CSV / Sheets', 'Exporter en CSV / Sheets')),
              subtitle: Text(
                s.tr('Opens in Excel & Google Sheets', 'Compatible Excel & Google Sheets'),
              ),
              onTap: () {
                Navigator.pop(ctx);
                ReportExportService.exportProjectCsv(project);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showAddEntryDialog(BuildContext context, FarmProject project) {
    final s = widget.service;
    final feedCtrl = TextEditingController();
    final weightGainCtrl = TextEditingController();
    final fishAddedCtrl = TextEditingController(text: '0');
    final fishSoldCtrl = TextEditingController(text: '0');
    final fishDeadCtrl = TextEditingController(text: '0');
    final phCtrl = TextEditingController(text: project.targetPh.toString());
    final tempCtrl = TextEditingController(text: project.targetTempC.toString());
    final gainCtrl = TextEditingController(text: '0');
    final lossCtrl = TextEditingController(text: '0');
    final noteCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.tr('Add Daily Entry', 'Nouvelle entrée')),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: feedCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: s.tr('Feed Bought / Given (kg)', 'Aliment (kg)'),
                ),
              ),
              TextField(
                controller: weightGainCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: s.tr('Fish Weight Gain (kg)', 'Gain de poids (kg)'),
                  helperText: s.tr('Used to calculate live FCR', 'Utilisé pour le calcul du FCR'),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: fishAddedCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: s.tr('Fish Added', 'Ajoutés'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: fishSoldCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: s.tr('Fish Sold', 'Vendus'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: fishDeadCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: s.tr('Dead', 'Morts'),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: phCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(labelText: 'pH'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: tempCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: s.tr('Temp (°C)', 'Temp (°C)'),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: gainCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: s.tr('Gain (FCFA)', 'Gain (FCFA)'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: lossCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: s.tr('Loss (FCFA)', 'Perte (FCFA)'),
                      ),
                    ),
                  ),
                ],
              ),
              TextField(
                controller: noteCtrl,
                decoration: InputDecoration(
                  labelText: s.tr('Note (optional)', 'Note (optionnel)'),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(s.tr('Cancel', 'Annuler')),
          ),
          ElevatedButton(
            onPressed: () {
              final entry = DailyEntry(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                date: DateTime.now(),
                feedKgBought: double.tryParse(feedCtrl.text) ?? 0,
                fishWeightGainKg: double.tryParse(weightGainCtrl.text) ?? 0,
                fishAdded: int.tryParse(fishAddedCtrl.text) ?? 0,
                fishSold: int.tryParse(fishSoldCtrl.text) ?? 0,
                fishDead: int.tryParse(fishDeadCtrl.text) ?? 0,
                phLevel: double.tryParse(phCtrl.text) ?? project.targetPh,
                temperatureC: double.tryParse(tempCtrl.text) ?? project.targetTempC,
                dailyGain: double.tryParse(gainCtrl.text) ?? 0,
                dailyLoss: double.tryParse(lossCtrl.text) ?? 0,
                note: noteCtrl.text.trim(),
              );

              setState(() {
                project.entries.insert(0, entry);
              });
              Navigator.pop(ctx);
            },
            child: Text(s.tr('Save', 'Enregistrer')),
          ),
        ],
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  final String label;
  final String value;
  const _MiniMetric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}