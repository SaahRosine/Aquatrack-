import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

class AiAssistantScreen extends StatelessWidget {
  final Function(ActiveScreen) onNavigate;
  const AiAssistantScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const KickerText('AQUATRACK HELP'),
        const PageTitle('AI assistant'),
        const Text(
          'Ask about your records or get help with daily fish farm tasks.',
          style: TextStyle(color: AppColors.textMuted),
        ),
        const SizedBox(height: 12),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.lightBlueBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'SAMPLE CONVERSATION',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
          ),
        ),
        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.lightBlueBg.withOpacity(0.55),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KickerText('YOU'),
              SizedBox(height: 4),
              Text(
                'What should I check before the next feeding?',
                style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KickerText('AQUATRACK ASSISTANT'),
              SizedBox(height: 6),
              Text(
                'Check the latest temperature and dissolved oxygen first, then watch how actively the fish are feeding.',
                style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark),
              ),
              SizedBox(height: 8),
              Text(
                'Your last log shows 12 kg of feed at 08:00. Use it as a reference and record any changes in appetite.',
                style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        _softActionButton('Open water parameters', () => onNavigate(ActiveScreen.parameters)),
        const SizedBox(height: 8),
        _softActionButton('See feeding entries', () => onNavigate(ActiveScreen.entries)),
      ],
    );
  }

  Widget _softActionButton(String label, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightBlueBg.withOpacity(0.75),
          foregroundColor: AppColors.primaryBlue,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}