/// Тоглоомын картын сэдэв (Theme) загвар.
class GameTheme {
  const GameTheme({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.symbols,
  });

  final String id;
  final String name;
  final String icon;
  final String description;
  final List<String> symbols;

  /// Mobile & Tech Theme (Default)
  static const mobileTech = GameTheme(
    id: 'tech',
    name: 'Mobile Tech',
    icon: '💻',
    description: 'Flutter, Android, Gadgets & Code',
    symbols: [
      '📱', '💻', '🤖', '⚡', '🚀', '🐛',
      '💾', '🌐', '📡', '🎮', '💡', '🔥',
    ],
  );

  /// Animals Theme
  static const animals = GameTheme(
    id: 'animals',
    name: 'Animals',
    icon: '🐶',
    description: 'Cute animals and creatures',
    symbols: [
      '🐶', '🐱', '🐭', '🐹', '🐰', '🦊',
      '🐻', '🐼', '🐨', '🐯', '🦁', '🐸',
    ],
  );

  /// Food & Fruits Theme
  static const food = GameTheme(
    id: 'food',
    name: 'Food & Sweets',
    icon: '🍕',
    description: 'Delicious food, snacks, and fruits',
    symbols: [
      '🍕', '🍔', '🍟', '🍩', '🍦', '🍓',
      '🥑', '🍉', '🍿', '🍣', '🥞', '🥐',
    ],
  );

  /// Gaming & Sports Theme
  static const gaming = GameTheme(
    id: 'gaming',
    name: 'Gaming & Sports',
    icon: '🎮',
    description: 'Sports, arcade, and video games',
    symbols: [
      '⚽', '🏀', '🎾', '🎳', '🎯', '🎲',
      '🧩', '🏆', '🥇', '👾', '🕹️', '🎸',
    ],
  );

  /// Space Theme
  static const space = GameTheme(
    id: 'space',
    name: 'Outer Space',
    icon: '🚀',
    description: 'Galaxies, planets, and rockets',
    symbols: [
      '🚀', '🛸', '🛰️', '🌍', '🌕', '⭐',
      '☄️', '🌌', '👽', '🪐', '🔭', '☀️',
    ],
  );

  static const List<GameTheme> allThemes = [
    mobileTech,
    animals,
    food,
    gaming,
    space,
  ];
}
