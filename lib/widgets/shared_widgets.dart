import 'package:flutter/material.dart';

class AquaTrackLogo extends StatelessWidget {
  final double size;
  const AquaTrackLogo({super.key, this.size = 34});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primary, primary.withValues(alpha: 0.65)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(Icons.set_meal_rounded, color: Colors.white, size: size * 0.62),
    );
  }
}

class AiAssistantFab extends StatelessWidget {
  final VoidCallback onTap;
  const AiAssistantFab({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return FloatingActionButton.small(
      heroTag: 'ai_assistant_fab',
      onPressed: onTap,
      tooltip: 'AI Assistant',
      backgroundColor: primary,
      foregroundColor: Colors.white,
      child: const Icon(Icons.auto_awesome_rounded),
    );
  }
}