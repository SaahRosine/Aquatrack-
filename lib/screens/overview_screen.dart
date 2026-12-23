import 'package:flutter/material.dart';
import '../services/mock_farm_service.dart';

class OverviewScreen extends StatelessWidget {
  final MockFarmService service;
  const OverviewScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final s = service;
    final totalFeed = s.activeProjects.fold<double>(0, (sum, p) => sum + p.totalFeedKg);
    final totalWeightGain = s.activeProjects.fold<double>(0, (sum, p) => sum + p.totalWeightGainKg);
    final avgFcr = totalWeightGain > 0 ? totalFeed / totalWeightGain : null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          s.tr('Mini Dashboard', 'Mini Tableau de bord'),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: s.tr('Total Gain', 'Gains totaux'),
                value: '${s.totalGain.toStringAsFixed(0)} FCFA',
                icon: Icons.trending_up_rounded,
                color: Colors.green,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                label: s.tr('Total Loss', 'Pertes totales'),
                value: '${s.totalLoss.toStringAsFixed(0)} FCFA',
                icon: Icons.trending_down_rounded,
                color: Colors.red,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: s.tr('Net Profit', 'Bénéfice net'),
                value: '${s.netProfit.toStringAsFixed(0)} FCFA',
                icon: Icons.account_balance_wallet_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatCard(
                label: s.tr('Avg. FCR', 'FCR Moyen'),
                value: avgFcr != null ? avgFcr.toStringAsFixed(2) : '—',
                icon: Icons.scale_rounded,
                color: Colors.teal,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          s.tr('Active Projects (${s.activeProjects.length})', 'Projets actifs (${s.activeProjects.length})'),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...s.activeProjects.map(
          (p) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.water_rounded)),
              title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(
                '${p.location} • ${p.currentFishCount} fish • FCR: ${p.fcr != null ? p.fcr!.toStringAsFixed(2) : 'N/A'}',
              ),
              trailing: Text(
                '${p.netProfit >= 0 ? '+' : ''}${p.netProfit.toStringAsFixed(0)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: p.netProfit >= 0 ? Colors.green : Colors.red,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _StatCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 2),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}