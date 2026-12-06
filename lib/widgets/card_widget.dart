import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../logic/game_provider.dart';
import '../models/memory_card.dart';

/// Гоёмсог 3D эргэлттэй карт widget (Дэлгүүрээс авсан картын ар талын загвартай).
class CardWidget extends StatelessWidget {
  const CardWidget({super.key, required this.card, required this.onTap});

  final MemoryCard card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final game = context.watch<GameProvider>();
    final isFlipped = card.isVisible;

    return AnimatedOpacity(
      opacity: card.isMatched ? 0.0 : 1.0,
      duration: const Duration(milliseconds: 300),
      child: IgnorePointer(
        ignoring: card.isMatched,
        child: GestureDetector(
          onTap: onTap,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: isFlipped ? 1 : 0),
            duration: const Duration(milliseconds: 350),
            builder: (context, value, child) {
              final angle = value * math.pi;
              final showFront = angle >= math.pi / 2;

              return Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001) // perspective
                  ..rotateY(angle),
                alignment: Alignment.center,
                child: showFront
                    ? Transform(
                        transform: Matrix4.identity()..rotateY(math.pi),
                        alignment: Alignment.center,
                        child: _buildFront(scheme, card.symbol),
                      )
                    : _buildBack(scheme, game.activeCardBack),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBack(ColorScheme scheme, String activeStyle) {
    List<Color> gradientColors;
    Border? border;
    IconData iconData = Icons.psychology_outlined;

    if (activeStyle == 'card_gold') {
      gradientColors = [const Color(0xFFBF953F), const Color(0xFFFCF6BA), const Color(0xFFB38728)];
      border = Border.all(color: const Color(0xFFFFD700), width: 2.5);
      iconData = Icons.workspace_premium;
    } else if (activeStyle == 'card_neon') {
      gradientColors = [Colors.cyan, Colors.purpleAccent];
      border = Border.all(color: Colors.cyanAccent, width: 2);
      iconData = Icons.bolt;
    } else {
      gradientColors = [scheme.primary, scheme.primaryContainer];
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: border,
        boxShadow: [
          BoxShadow(
            color: (activeStyle == 'card_gold' ? Colors.amber : scheme.primary)
                .withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(
        iconData,
        color: Colors.white,
        size: 32,
      ),
    );
  }

  Widget _buildFront(ColorScheme scheme, String symbol) {
    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.primary.withOpacity(0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: FittedBox(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Text(symbol, style: const TextStyle(fontSize: 38)),
        ),
      ),
    );
  }
}
