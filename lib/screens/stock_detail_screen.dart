import 'package:flutter/material.dart';
import '../services/mock_farm_service.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

class StockDetailScreen extends StatelessWidget {
  final bool isGain;
  const StockDetailScreen({super.key, required this.isGain});

  @override
  Widget build(BuildContext context) {
    final color = isGain ? AppColors.gainGreen : AppColors.lossRed;
    final records = isGain ? FarmService.getGainRecords() : FarmService.getLossRecords();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const KickerText('POND NORTH / CYCLE 03'),
        PageTitle(isGain ? 'Stock gain' : 'Stock loss'),
        Text(
          isGain ? 'Fish added to Pond North this cycle.' : 'Fish lost from Pond North this cycle.',
          style: const TextStyle(color: AppColors.textMuted),
        ),
        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.lightBlueBg.withOpacity(0.55),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const KickerText('CUMULATIVE TOTAL'),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'JUN 1–14',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    isGain ? '+320' : '-24',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: color),
                  ),
                  const SizedBox(width: 8),
                  Text(isGain ? 'fish added' : 'fish lost', style: const TextStyle(color: AppColors.textMuted)),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [6.0, 20.0, 20.0, 48.0, 48.0, 76.0, 76.0].asMap().entries.map((e) {
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: e.value,
                      decoration: BoxDecoration(
                        color: e.key == 6 ? AppColors.primaryBlue : AppColors.mediumBlue,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Jun 1', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  Text('Jun 14', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        SectionHeader(
          left: isGain ? 'Recent gain records' : 'Recent loss records',
          right: '${records.length} records',
        ),
        const SizedBox(height: 10),
        ...records.map((r) => RecordTile(
              title: r.title,
              subtitle: r.subtitle,
              trailing: r.valueText,
              valueColor: color,
              icon: isGain ? Icons.north_east : Icons.south_east,
            )),
      ],
    );
  }
}