import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

class ProfileScreen extends StatelessWidget {
  final Function(ActiveScreen) onNavigate;
  const ProfileScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const KickerText('YOUR AQUATRACK ACCOUNT'),
        const PageTitle('Profile'),
        const Text('Your account and farm workspace.', style: TextStyle(color: AppColors.textMuted)),
        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.lightBlueBg.withOpacity(0.6),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KickerText('FARM MANAGER'),
              SizedBox(height: 4),
              Text('Alex Morgan', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 2),
              Text('alex@pondnorth.example', style: TextStyle(color: Color(0xFF475569))),
            ],
          ),
        ),
        const SizedBox(height: 20),

        const Text('Workspace', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const KeyValueRow(label: 'Active project', value: 'Pond North'),
        const KeyValueRow(label: 'Role', value: 'Farm manager'),
        const KeyValueRow(label: 'Preferred units', value: 'Metric'),
        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => onNavigate(ActiveScreen.parameters),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lightBlueBg,
              foregroundColor: AppColors.primaryBlue,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('View parameters', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}