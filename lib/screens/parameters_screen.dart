import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

class ParametersScreen extends StatelessWidget {
  const ParametersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const KickerText('POND NORTH / CYCLE 03'),
        const PageTitle('Parameters'),
        const Text(
          'Review the most recent water-quality readings and project settings.',
          style: TextStyle(color: AppColors.textMuted),
        ),
        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.lightBlueBg.withOpacity(0.6),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KickerText('LATEST WATER CHECK'),
              SizedBox(height: 4),
              Text('Jun 14 at 07:30', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(height: 12),

        const KeyValueRow(label: 'Water temperature', value: '27.4 °C'),
        const KeyValueRow(label: 'Dissolved oxygen', value: '6.2 mg/L'),
        const KeyValueRow(label: 'pH', value: '7.4'),
        const SizedBox(height: 16),

        const Text('Project settings', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const KeyValueRow(label: 'Measurement units', value: 'Metric'),
        const KeyValueRow(label: 'Production cycle', value: 'Cycle 03'),
      ],
    );
  }
}