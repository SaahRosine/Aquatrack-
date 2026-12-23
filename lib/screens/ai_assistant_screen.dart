import 'package:flutter/material.dart';
import '../services/mock_farm_service.dart';

class AiAssistantScreen extends StatefulWidget {
  final MockFarmService service;
  const AiAssistantScreen({super.key, required this.service});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final TextEditingController _ctrl = TextEditingController();
  final List _messages = [
    {
      'role': 'ai',
      'text': 'Hi! Ask me about fish feeding, water pH, temperature, or mortality.',
    },
  ];

  void _send(String text) {
    final clean = text.trim();
    if (clean.isEmpty) return;
    setState(() {
      _messages.add({'role': 'user', 'text': clean});
      _messages.add({
        'role': 'ai',
        'text': 'Good check! Keep water pH between 6.5 and 8.0 and log daily mortality in Entries.',
      });
    });
    _ctrl.clear();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return Scaffold(
      appBar: AppBar(title: Text(s.tr('AI Assistant', 'Assistant IA'))),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, i) {
                final m = _messages[i];
                final isUser = m['role'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Card(
                    color: isUser
                        ? Theme.of(context).colorScheme.primaryContainer
                        : null,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(m['text'] ?? ''),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    decoration: InputDecoration(
                      hintText: s.tr('Ask anything...', 'Posez une question...'),
                      border: const OutlineInputBorder(),
                    ),
                    onSubmitted: _send,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  icon: const Icon(Icons.send_rounded),
                  onPressed: () => _send(_ctrl.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}