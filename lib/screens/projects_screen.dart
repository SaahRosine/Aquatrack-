import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../services/mock_farm_service.dart';
import 'new_project_screen.dart';

class ProjectsScreen extends StatelessWidget {
  final MockFarmService service;
  const ProjectsScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final s = service;
    return Scaffold(
      appBar: AppBar(
        title: Text(s.tr('All Projects', 'Tous les projets')),
        actions: [
          IconButton(
            tooltip: s.tr('New Project', 'Nouveau Projet'),
            icon: const Icon(Icons.add_rounded),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => NewProjectScreen(service: s)),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: s,
        builder: (context, _) {
          if (s.projects.isEmpty) {
            return Center(child: Text(s.tr('No projects created yet.', 'Aucun projet créé.')));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: s.projects.length,
            itemBuilder: (context, i) {
              final p = s.projects[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              p.name,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          Chip(
                            label: Text(p.isArchived
                                ? s.tr('Archived', 'Archivé')
                                : s.tr('Active', 'Actif')),
                            backgroundColor: p.isArchived
                                ? Colors.grey.withValues(alpha: 0.2)
                                : Colors.green.withValues(alpha: 0.2),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('${p.species} • ${p.location}'),
                      Text('${s.tr('Fish', 'Poissons')}: ${p.currentFishCount} • pH: ${p.targetPh} • ${p.targetTempC}°C'),
                      Text(
                        '${s.tr('Net', 'Net')}: ${p.netProfit.toStringAsFixed(0)} FCFA',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: p.netProfit >= 0 ? Colors.green : Colors.red,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => _editParametersDialog(context, s, p),
                            icon: const Icon(Icons.tune_rounded, size: 18),
                            label: Text(s.tr('Parameters', 'Paramètres')),
                          ),
                          if (!p.isArchived)
                            OutlinedButton.icon(
                              onPressed: () => s.archiveProject(p.id),
                              icon: const Icon(Icons.archive_outlined, size: 18),
                              label: Text(s.tr('Archive', 'Archiver')),
                            )
                          else ...[
                            FilledButton.tonalIcon(
                              onPressed: () => s.restoreProject(p.id),
                              icon: const Icon(Icons.restart_alt_rounded, size: 18),
                              label: Text(s.tr('Start Back', 'Reprendre')),
                            ),
                            IconButton(
                              tooltip: s.tr('Delete permanently', 'Supprimer définitivement'),
                              icon: const Icon(Icons.delete_forever_rounded, color: Colors.red),
                              onPressed: () => s.deleteProjectPermanently(p.id),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _editParametersDialog(BuildContext context, MockFarmService s, FarmProject p) {
    final phCtrl = TextEditingController(text: p.targetPh.toString());
    final tempCtrl = TextEditingController(text: p.targetTempC.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('${s.tr('Parameters', 'Paramètres')} – ${p.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: phCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Target Water pH'),
            ),
            TextField(
              controller: tempCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Target Temp (°C)'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(s.tr('Cancel', 'Annuler'))),
          FilledButton(
            onPressed: () {
              s.updateProjectParameters(
                p.id,
                double.tryParse(phCtrl.text) ?? p.targetPh,
                double.tryParse(tempCtrl.text) ?? p.targetTempC,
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