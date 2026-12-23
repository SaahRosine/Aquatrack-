import 'package:flutter/material.dart';
import '../models/farm_models.dart';
import '../services/mock_farm_service.dart';
import '../theme/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  final MockFarmService service;
  const ProfileScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final s = service;
    return Scaffold(
      appBar: AppBar(title: Text(s.tr('Profile', 'Profil'))),
      body: ListenableBuilder(
        listenable: s,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  radius: 26,
                  child: Icon(s.profile.isCreated ? Icons.person : Icons.add_a_photo_outlined),
                ),
                title: Text(
                  s.profile.isCreated ? s.profile.fullName : s.tr('Create your profile', 'Créez votre profil'),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  s.profile.isCreated
                      ? '${s.profile.farmName} • ${s.profile.location}'
                      : s.tr('Tap to add name, farm, photo & contact', 'Appuyez pour ajouter vos informations'),
                ),
                trailing: const Icon(Icons.edit_outlined),
                onTap: () => _editProfileDialog(context, s),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.palette_outlined),
                    title: Text(s.tr('Appearance (App Colors)', 'Apparence (Couleurs)')),
                    subtitle: Wrap(
                      spacing: 8,
                      children: AppAccent.values.map((accent) {
                        final selected = s.accent == accent;
                        return GestureDetector(
                          onTap: () => s.setAccent(accent),
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: AppColors.accentColor(accent),
                            child: selected ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.calendar_month_outlined),
                    title: Text(s.tr('Calendar & Events', 'Calendrier et événements')),
                    subtitle: Text('${s.events.length} ${s.tr('upcoming', 'à venir')}'),
                    onTap: () => _showSimpleSheet(
                      context,
                      s.tr('Calendar & Events', 'Calendrier et événements'),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: s.events.map((e) => ListTile(leading: const Icon(Icons.event), title: Text(e))).toList(),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.workspaces_outline),
                    title: Text(s.tr('Workspace', 'Espace de travail')),
                    subtitle: Text('${s.activeProjects.length} ${s.tr('active ponds', 'étangs actifs')}'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.archive_outlined),
                    title: Text(s.tr('Archive (Old Projects)', 'Archives (Anciens projets)')),
                    subtitle: Text('${s.archivedProjects.length} ${s.tr('archived', 'archivés')}'),
                    onTap: () => _showArchiveSheet(context, s),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.help_outline_rounded),
                    title: Text(s.tr('Help & Feedback', 'Aide et commentaires')),
                    onTap: () => _showSimpleSheet(
                      context,
                      s.tr('Help & Feedback', 'Aide et commentaires'),
                      Text(s.tr('Send feedback or ask for help at support@aquatrack.app', 'Contactez-nous sur support@aquatrack.app')),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.info_outline_rounded),
                    title: Text(s.tr('About Us', 'À propos')),
                    onTap: () => _showSimpleSheet(
                      context,
                      s.tr('About AquaTrack', 'À propos d’AquaTrack'),
                      Text(s.tr(
                        'AquaTrack helps fish farmers record daily water parameters, feed, fish counts, mortality, gains and losses—and archive completed harvest cycles.',
                        'AquaTrack aide les pisciculteurs à suivre quotidiennement l’eau, les aliments, le stock, la mortalité, les gains et les pertes.',
                      )),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _editProfileDialog(BuildContext context, MockFarmService s) {
    final nameCtrl = TextEditingController(text: s.profile.fullName);
    final farmCtrl = TextEditingController(text: s.profile.farmName);
    final locCtrl = TextEditingController(text: s.profile.location);
    final phoneCtrl = TextEditingController(text: s.profile.phone);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(s.tr('Your Profile', 'Votre profil')),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: InputDecoration(labelText: s.tr('Full Name', 'Nom complet'))),
              TextField(controller: farmCtrl, decoration: InputDecoration(labelText: s.tr('Farm Name', 'Nom de la ferme'))),
              TextField(controller: locCtrl, decoration: InputDecoration(labelText: s.tr('Location', 'Localisation'))),
              TextField(controller: phoneCtrl, decoration: InputDecoration(labelText: s.tr('Phone', 'Téléphone'))),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(s.tr('Cancel', 'Annuler'))),
          FilledButton(
            onPressed: () {
              s.saveProfile(UserProfile(
                fullName: nameCtrl.text,
                farmName: farmCtrl.text,
                location: locCtrl.text,
                phone: phoneCtrl.text,
              ));
              Navigator.pop(context);
            },
            child: Text(s.tr('Save', 'Enregistrer')),
          ),
        ],
      ),
    );
  }

  void _showArchiveSheet(BuildContext context, MockFarmService s) {
    showModalBottomSheet(
      context: context,
      builder: (_) => ListenableBuilder(
        listenable: s,
        builder: (context, _) => Padding(
          padding: const EdgeInsets.all(16),
          child: s.archivedProjects.isEmpty
              ? Center(child: Text(s.tr('No archived projects yet.', 'Aucun projet archivé.')))
              : ListView(
                  shrinkWrap: true,
                  children: s.archivedProjects
                      .map((p) => ListTile(
                            title: Text(p.name),
                            subtitle: Text('${p.location} • Net: ${p.netProfit.toStringAsFixed(0)} FCFA'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_forever_rounded, color: Colors.red),
                              tooltip: s.tr('Delete permanently', 'Supprimer définitivement'),
                              onPressed: () => s.deleteProjectPermanently(p.id),
                            ),
                          ))
                      .toList(),
                ),
        ),
      ),
    );
  }

  void _showSimpleSheet(BuildContext context, String title, Widget child) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}