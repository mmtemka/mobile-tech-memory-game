import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../logic/game_provider.dart';
import '../models/score_entry.dart';
import 'game_screen.dart';

/// Хожсон дэлгэц (Од, оноо, амжилт).
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.read<GameProvider>();
    final theme = Theme.of(context);
    final score = game.calculateScore();
    final stars = game.calculateStars();

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🎉', style: TextStyle(fontSize: 64)),
                const SizedBox(height: 8),
                Text('Баяр хүргэе, Та хожлоо!',
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                // Оддын үнэлгээ
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 1; i <= 3; i++)
                      Icon(
                        i <= stars ? Icons.star_rounded : Icons.star_border_rounded,
                        color: Colors.amber,
                        size: 44,
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _RowInfo(label: 'Сэдэв', value: game.theme.name),
                        const Divider(height: 16),
                        _RowInfo(label: 'Түвшин', value: game.level.label),
                        const Divider(height: 16),
                        _RowInfo(label: 'Нийт оноо', value: '$score pts'),
                        const Divider(height: 16),
                        _RowInfo(label: 'Хугацаа', value: formatSeconds(game.seconds)),
                        const Divider(height: 16),
                        _RowInfo(label: 'Алхам', value: '${game.moves}'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton.icon(
                    onPressed: () {
                      game.startGame(game.level);
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const GameScreen()),
                      );
                    },
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Дахин тоглох'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        Navigator.of(context).popUntil((r) => r.isFirst),
                    icon: const Icon(Icons.home_outlined),
                    label: const Text('Нүүр хуудас'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RowInfo extends StatelessWidget {
  const _RowInfo({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyLarge),
        Text(value,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
