import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../logic/game_provider.dart';
import '../models/shop_item.dart';
import '../widgets/app_background.dart';

/// Тоглоомын барааны дэлгүүр (Shop Screen).
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();
    final theme = Theme.of(context);

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Тоглоомын Дэлгүүр'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.amberAccent),
                  ),
                  child: Row(
                    children: [
                      const Text('🪙', style: TextStyle(fontSize: 16)),
                      const SizedBox(width: 6),
                      Text('${game.playerCoins} pts',
                          style: const TextStyle(
                            color: Colors.amberAccent,
                            fontWeight: FontWeight.bold,
                          )),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Оноогоо ашиглан шинэ загвар болон сэдвүүдийн түгжээг тайлаарай!',
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 16),
            for (final item in ShopItem.items)
              _ShopItemCard(item: item),
          ],
        ),
      ),
    );
  }
}

class _ShopItemCard extends StatelessWidget {
  const _ShopItemCard({required this.item});

  final ShopItem item;

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();
    final unlocked = game.isUnlocked(item.id);
    final canAfford = game.playerCoins >= item.price;
    final isEquipped = item.type == ShopItemType.cardBack &&
        game.activeCardBack == item.id;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isEquipped
              ? Colors.cyanAccent
              : (unlocked ? Colors.greenAccent.withOpacity(0.5) : Colors.white12),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(item.icon, style: const TextStyle(fontSize: 32)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    )),
                const SizedBox(height: 4),
                Text(item.description,
                    style: const TextStyle(fontSize: 13, color: Colors.white70)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('🪙 ', style: TextStyle(fontSize: 14)),
                    Text('${item.price} pts',
                        style: const TextStyle(
                          color: Colors.amberAccent,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          isEquipped
              ? const Chip(
                  backgroundColor: Colors.cyan,
                  label: Text('Сонгосон',
                      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
                )
              : unlocked
                  ? OutlinedButton(
                      onPressed: () => game.equipItem(item.id),
                      child: const Text('Сонгох'),
                    )
                  : FilledButton(
                      onPressed: canAfford
                          ? () {
                              final success = game.buyItem(item.id, item.price);
                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          '${item.name} амжилттай нээгдлээ! 🎉')),
                                );
                              }
                            }
                          : null,
                      child: const Text('Авах'),
                    ),
        ],
      ),
    );
  }
}
