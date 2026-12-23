import 'package:flutter/material.dart';
import '../services/mock_farm_service.dart';

class GainScreen extends StatelessWidget {
  final MockFarmService service;
  const GainScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final s = service;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.trending_up_rounded, color: Colors.green)),
            title: Text(s.tr('Total Gains', 'Gains totaux')),
            trailing: Text(
              '+${s.totalGain.toStringAsFixed(0)} FCFA',
              style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...s.activeProjects.expand((p) => p.entries
            .where((e) => e.dailyGain > 0)
            .map((e) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(p.name),
                    subtitle: Text('${e.date.day}/${e.date.month}/${e.date.year} • ${e.fishSold} sold'),
                    trailing: Text(
                      '+${e.dailyGain.toStringAsFixed(0)} FCFA',
                      style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                    ),
                  ),
                ))),
      ],
    );
  }
}

class LossScreen extends StatelessWidget {
  final MockFarmService service;
  const LossScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final s = service;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.trending_down_rounded, color: Colors.red)),
            title: Text(s.tr('Total Losses', 'Pertes totales')),
            trailing: Text(
              '-${s.totalLoss.toStringAsFixed(0)} FCFA',
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...s.activeProjects.expand((p) => p.entries
            .where((e) => e.dailyLoss > 0 || e.fishDead > 0)
            .map((e) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(p.name),
                    subtitle: Text('${e.date.day}/${e.date.month}/${e.date.year} • ${e.fishDead} dead • ${e.feedKgBought}kg feed'),
                    trailing: Text(
                      '-${e.dailyLoss.toStringAsFixed(0)} FCFA',
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),
                ))),
      ],
    );
  }
}