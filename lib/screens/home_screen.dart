import 'package:flutter/material.dart';
import '../services/mock_farm_service.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  final MockFarmService service;
  const HomeScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final s = service;
    final fishList = [
      {
        'name': 'Nile Tilapia',
        'note': s.tr(
          'Hardy, fast-growing freshwater fish ideal for warm ponds (25–30°C, pH 6.5–8.5).',
          'Poisson d’eau douce robuste et à croissance rapide, idéal en eau chaude (25–30°C, pH 6.5–8.5).',
        ),
        'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b3/Oreochromis-niloticus-Nairobi.JPG/640px-Oreochromis-niloticus-Nairobi.JPG',
      },
      {
        'name': 'African Catfish (Clarias)',
        'note': s.tr(
          'Tolerates low oxygen and high stocking density. Popular for high-yield tanks.',
          'Tolère faible oxygène et forte densité. Très populaire pour les bacs à haut rendement.',
        ),
        'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a3/Clarias_gariepinus.jpg/640px-Clarias_gariepinus.jpg',
      },
      {
        'name': 'Common Carp',
        'note': s.tr(
          'Bottom-feeding omnivore that adapts well to earthen ponds and mixed diets.',
          'Omnivore de fond bien adapté aux étangs en terre et aux régimes variés.',
        ),
        'img': 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3b/Cyprinus_carpio.jpg/640px-Cyprinus_carpio.jpg',
      },
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.tr('Welcome to AquaTrack', 'Bienvenue sur AquaTrack'),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  s.tr(
                    'Track your ponds daily: water parameters, fish count, feed bought, mortality, gains and losses—all in one place.',
                    'Suivez vos étangs chaque jour : paramètres de l’eau, poissons, aliments, mortalité, gains et pertes.',
                  ),
                ),
                if (!s.profile.isCreated) ...[
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProfileScreen(service: s)),
                    ),
                    icon: const Icon(Icons.person_add_alt_1_rounded),
                    label: Text(s.tr('Create Your Profile', 'Créer votre profil')),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          s.tr('Popular Farmed Fishes', 'Poissons d’élevage populaires'),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...fishList.map(
          (fish) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 160,
                  width: double.infinity,
                  child: Image.network(
                    fish['img']!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
                      child: const Center(child: Icon(Icons.set_meal_rounded, size: 48)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(fish['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(fish['note']!),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}