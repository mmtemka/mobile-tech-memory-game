import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../logic/game_provider.dart';
import '../models/score_entry.dart';
import '../services/score_service.dart';
import '../widgets/card_widget.dart';
import 'result_screen.dart';

/// Тоглоомын дэлгэц (Pause, Hint, Stats, Grid).
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final GameProvider _game;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _game = context.read<GameProvider>();
    _game.addListener(_onGameChanged);
  }

  @override
  void dispose() {
    _game.removeListener(_onGameChanged);
    super.dispose();
  }

  void _onGameChanged() {
    if (_finished || !_game.isWon) return;
    _finished = true;

    context.read<ScoreService>().saveScore(
          ScoreEntry(
            levelName: _game.level.label,
            moves: _game.moves,
            seconds: _game.seconds,
            playedAt: DateTime.now(),
            score: _game.calculateScore(),
            stars: _game.calculateStars(),
            themeName: _game.theme.name,
          ),
        );

    Future<void>.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const ResultScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${_game.theme.icon} ${_game.level.label}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.lightbulb_outline),
            tooltip: 'Тусламж (Hint)',
            onPressed: () => _game.useHint(),
          ),
          IconButton(
            icon: Icon(_game.isPaused ? Icons.play_arrow : Icons.pause),
            tooltip: _game.isPaused ? 'Үргэлжлүүлэх' : 'Түр зогсоох',
            onPressed: () => _game.togglePause(),
          ),
        ],
      ),
      body: Consumer<GameProvider>(
        builder: (context, game, _) {
          if (game.isPaused) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('⏸️', style: TextStyle(fontSize: 64)),
                  const SizedBox(height: 16),
                  Text('Тоглоом түр зогссон байна',
                      style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => game.togglePause(),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Үргэлжлүүлэх'),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _Stat(
                        icon: Icons.timer_outlined,
                        text: formatSeconds(game.seconds)),
                    _Stat(
                        icon: Icons.touch_app_outlined,
                        text: '${game.moves} алхам'),
                    _Stat(
                        icon: Icons.star_border_rounded,
                        text: '${game.calculateScore()} оноо'),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: game.level.cols,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: game.cards.length,
                    itemBuilder: (context, i) => CardWidget(
                      card: game.cards[i],
                      onTap: () => game.onCardTap(i),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 4),
        Text(text, style: Theme.of(context).textTheme.titleSmall),
      ],
    );
  }
}
