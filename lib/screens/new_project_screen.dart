import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../services/mock_farm_service.dart';

class NewProjectScreen extends StatefulWidget {
  final MockFarmService service;
  const NewProjectScreen({super.key, required this.service});

  @override
  State<NewProjectScreen> createState() => _NewProjectScreenState();
}

class _NewProjectScreenState extends State<NewProjectScreen> {
  final _nameCtrl = TextEditingController();
  final _locCtrl = TextEditingController();
  final _speciesCtrl = TextEditingController(text: 'Nile Tilapia');
  final _countCtrl = TextEditingController(text: '500');
  final _phCtrl = TextEditingController(text: '7.2');
  final _tempCtrl = TextEditingController(text: '26.5');
  final _notesCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return Scaffold(
      appBar: AppBar(title: Text(s.tr('New Project', 'Nouveau Projet'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: s.tr('Project / Pond Name', 'Nom du projet / étang'), border: const OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _locCtrl, decoration: InputDecoration(labelText: s.tr('Location', 'Localisation'), border: const OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _speciesCtrl, decoration: InputDecoration(labelText: s.tr('Fish Species', 'Espèce de poisson'), border: const OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _countCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Initial Number of Fish', 'Nombre initial de poissons'), border: const OutlineInputBorder())),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: TextField(controller: _phCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Target Water pH', 'pH cible de l’eau'), border: const OutlineInputBorder()))),
              const SizedBox(width: 10),
              Expanded(child: TextField(controller: _tempCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.tr('Target Temp (°C)', 'Temp. cible (°C)'), border: const OutlineInputBorder()))),
            ],
          ),
          const SizedBox(height: 12),
          TextField(controller: _notesCtrl, maxLines: 3, decoration: InputDecoration(labelText: s.tr('Daily Care / Notes', 'Notes quotidiennes'), border: const OutlineInputBorder())),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              if (_nameCtrl.text.trim().isEmpty) return;
              s.addProject(FarmProject(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: _nameCtrl.text.trim(),
                location: _locCtrl.text.trim(),
                species: _speciesCtrl.text.trim(),
                startDate: DateTime.now(),
                initialFishCount: int.tryParse(_countCtrl.text) ?? 0,
                targetPh: double.tryParse(_phCtrl.text) ?? 7.2,
                targetTempC: double.tryParse(_tempCtrl.text) ?? 26.5,
                notes: _notesCtrl.text.trim(),
              ));
              Navigator.pop(context);
            },
            icon: const Icon(Icons.check_rounded),
            label: Text(s.tr('Create Project', 'Créer le projet')),
          ),
        ],
      ),
    );
  }
}