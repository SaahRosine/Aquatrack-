import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../services/mock_farm_service.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

class OverviewScreen extends StatelessWidget {
  final Function(ActiveScreen) onNavigate;
  const OverviewScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final pond = FarmService.activePond;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const KickerText('YOUR FARM AT A GLANCE'),
        PageTitle(pond.name),
        Text('${pond.species} · ${pond.cycle} · Jun 1–14',
            style: const TextStyle(color: AppColors.textMuted)),
        const SizedBox(height: 16),

        // Hero Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.heroGradientStart, AppColors.lightBlueBg],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.water, size: 44, color: AppColors.primaryBlue),
              SizedBox(height: 14),
              Text(
                'FROM POND TO HARVEST',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
              ),
              SizedBox(height: 4),
              Text(
                'Fish farming, made clearer.',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
              SizedBox(height: 4),
              Text(
                'Track stock, log daily care, and spot changes before harvest.',
                style: TextStyle(fontSize: 13, color: Color(0xFF334155)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        const SectionHeader(left: 'Stock movement', right: 'Jun 1–14'),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => onNavigate(ActiveScreen.gain),
                child: _metricCard('Gain', '+320', 'fish added', AppColors.gainGreen, Icons.north_east),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GestureDetector(
                onTap: () => onNavigate(ActiveScreen.loss),
                child: _metricCard('Loss', '-24', 'fish lost', AppColors.lossRed, Icons.south_east),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        const SectionHeader(left: 'Latest entry', right: 'Jun 14'),
        const SizedBox(height: 10),
        const RecordTile(
          title: 'Morning feed',
          subtitle: 'Pond North · 08:00',
          trailing: '12 kg',
          valueColor: AppColors.primaryBlue,
          icon: Icons.receipt_long,
        ),
      ],
    );
  }

  Widget _metricCard(String title, String value, String sub, Color color, IconData arrow) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Icon(arrow, size: 16, color: color),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(sub, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
        ],
      ),
    );
  }
}