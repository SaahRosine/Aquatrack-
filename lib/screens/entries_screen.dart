import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../services/mock_farm_service.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

class EntriesScreen extends StatelessWidget {
  const EntriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = FarmService.getDailyEntries();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const KickerText('POND NORTH / CYCLE 03'),
        const PageTitle('Daily entries'),
        const Text(
          'A daily record of feeding, water checks, and stock changes.',
          style: TextStyle(color: AppColors.textMuted),
        ),
        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.lightBlueBg.withOpacity(0.55),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KickerText('JUN 1–14'),
              SizedBox(height: 4),
              Text('Activity log', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text(
                'Feeding, water quality, and stock events in one place.',
                style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        SectionHeader(left: 'Recent entries', right: '${entries.length} shown'),
        const SizedBox(height: 10),
        ...entries.map((e) {
          Color color = AppColors.primaryBlue;
          IconData icon = Icons.receipt_long;

          if (e.type == RecordType.gain || e.type == RecordType.sale) {
            color = AppColors.gainGreen;
            icon = Icons.north_east;
          } else if (e.type == RecordType.loss || e.type == RecordType.expense) {
            color = AppColors.lossRed;
            icon = Icons.south_east;
          } else if (e.type == RecordType.waterCheck) {
            icon = Icons.thermostat;
          }

          return RecordTile(
            title: e.title,
            subtitle: e.subtitle,
            trailing: e.valueText,
            valueColor: color,
            icon: icon,
          );
        }),
      ],
    );
  }
}