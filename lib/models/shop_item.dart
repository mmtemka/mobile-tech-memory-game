/// Дэлгүүрийн бараа (Картын ар талын дизайн эсвэл Тусгай сэдэв).
class ShopItem {
  const ShopItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.price,
    required this.type,
  });

  final String id;
  final String name;
  final String icon;
  final String description;
  final int price;
  final ShopItemType type;

  static const List<ShopItem> items = [
    ShopItem(
      id: 'card_neon',
      name: 'Neon Cyber Back',
      icon: '✨',
      description: 'Futuristic glowing neon design for card backs',
      price: 1000,
      type: ShopItemType.cardBack,
    ),
    ShopItem(
      id: 'card_gold',
      name: 'Royal Gold Back',
      icon: '👑',
      description: 'Luxury golden border and premium crown badge',
      price: 2500,
      type: ShopItemType.cardBack,
    ),
    ShopItem(
      id: 'theme_space',
      name: 'Outer Space Theme',
      icon: '🚀',
      description: 'Unlockable galaxy and planets theme',
      price: 3000,
      type: ShopItemType.themeUnlock,
    ),
  ];
}

enum ShopItemType {
  cardBack,
  themeUnlock,
}
