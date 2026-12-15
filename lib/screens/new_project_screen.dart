import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../theme/app_colors.dart';
import '../widgets/shared_widgets.dart';

class NewProjectScreen extends StatefulWidget {
  final Function(String name, String stockSummary) onProjectCreated;
  const NewProjectScreen({super.key, required this.onProjectCreated});

  @override
  State<NewProjectScreen> createState() => _NewProjectScreenState();
}

class _NewProjectScreenState extends State<NewProjectScreen> {
  final _nameCtrl = TextEditingController(text: 'Pond East');
  final _typeCtrl = TextEditingController(text: 'Freshwater pond');
  final _speciesCtrl = TextEditingController(text: 'Nile tilapia');
  final _stockCtrl = TextEditingController(text: '500 fish');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _typeCtrl.dispose();
    _speciesCtrl.dispose();
    _stockCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const KickerText('PROJECT SETUP'),
        const PageTitle('New project'),
        const Text(
          'Start a separate record for a pond, tank, or production cycle.',
          style: TextStyle(color: AppColors.textMuted),
        ),
        const SizedBox(height: 16),
        _inputField('Project name', _nameCtrl),
        _inputField('Farm type', _typeCtrl),
        _inputField('Species', _speciesCtrl),
        _inputField('Opening stock', _stockCtrl),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              final name = _nameCtrl.text.trim().isEmpty ? 'Pond East' : _nameCtrl.text.trim();
              final stock = '${_stockCtrl.text.replaceAll('fish', '').trim()} ${_speciesCtrl.text.trim()}';
              widget.onProjectCreated(name, stock);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Create sample project', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Sample details are prefilled for this prototype.',
          style: TextStyle(fontSize: 11, color: AppColors.textMuted),
        ),
      ],
    );
  }

  Widget _inputField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProjectCreatedScreen extends StatelessWidget {
  final String projectName;
  final String stockSummary;
  final Function(ActiveScreen) onNavigate;

  const ProjectCreatedScreen({
    super.key,
    required this.projectName,
    required this.stockSummary,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.lightBlueBg.withOpacity(0.6),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const KickerText('SAMPLE PROJECT CREATED'),
              const SizedBox(height: 6),
              Text(
                '$projectName is ready',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'Your sample freshwater pond starts with $stockSummary. No live records were changed.',
                style: const TextStyle(fontSize: 13, color: Color(0xFF475569)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => onNavigate(ActiveScreen.overview),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Back to Pond North', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}