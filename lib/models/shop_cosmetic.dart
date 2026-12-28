import 'package:flutter/material.dart';

/// Chủ đề màu gạch bông đang được chọn toàn app.
final ValueNotifier<String> activeTileTheme = ValueNotifier<String>('default');

class TileThemeDef {
  final String id;
  final String name;
  final String emoji;
  final int cost;
  final Color baseColor;
  final Color fillColor;
  final Color lineColor;
  final Color dotColor;
  final Color swatch;

  const TileThemeDef({
    required this.id,
    required this.name,
    required this.emoji,
    required this.cost,
    required this.baseColor,
    required this.fillColor,
    required this.lineColor,
    required this.dotColor,
    required this.swatch,
  });
}

class DecorItemDef {
  final String id;
  final String name;
  final String desc;
  final String emoji;
  final int cost;

  const DecorItemDef({
    required this.id,
    required this.name,
    required this.desc,
    required this.emoji,
    required this.cost,
  });
}

class ShopCosmetics {
  ShopCosmetics._();

  static const tileThemes = <TileThemeDef>[
    TileThemeDef(
      id: 'default',
      name: 'Kem xưa',
      emoji: '🟫',
      cost: 0,
      baseColor: Color(0xFFF2E6C8),
      fillColor: Color(0xFFE7D7B2),
      lineColor: Color(0xFF6E4423),
      dotColor: Color(0xFFB23A2A),
      swatch: Color(0xFFA9763F),
    ),
    TileThemeDef(
      id: 'teal',
      name: 'Xanh ngọc',
      emoji: '🟦',
      cost: 60,
      baseColor: Color(0xFFDDEEE9),
      fillColor: Color(0xFFC2DFD7),
      lineColor: Color(0xFF1E5B4F),
      dotColor: Color(0xFF2E7A6B),
      swatch: Color(0xFF3E6B63),
    ),
    TileThemeDef(
      id: 'yellow',
      name: 'Vàng ấm',
      emoji: '🟨',
      cost: 80,
      baseColor: Color(0xFFF8EBC2),
      fillColor: Color(0xFFF1D78A),
      lineColor: Color(0xFFB57A1A),
      dotColor: Color(0xFFC97A2E),
      swatch: Color(0xFFD99A2B),
    ),
    TileThemeDef(
      id: 'brick',
      name: 'Hồng gạch',
      emoji: '🟥',
      cost: 100,
      baseColor: Color(0xFFF4DFD8),
      fillColor: Color(0xFFE8C1B6),
      lineColor: Color(0xFF9C2F22),
      dotColor: Color(0xFFB23A2A),
      swatch: Color(0xFFB23A2A),
    ),
  ];

  static const decorItems = <DecorItemDef>[
    DecorItemDef(
      id: 'plant',
      name: 'Cây xanh gốm',
      desc: 'Chậu cây xanh mát đặt cạnh hiên tiệm.',
      emoji: '🪴',
      cost: 80,
    ),
    DecorItemDef(
      id: 'fan',
      name: 'Quạt máy xanh',
      desc: 'Chiếc quạt bàn cổ điển mát rượi ngày hè.',
      emoji: '🌀',
      cost: 100,
    ),
    DecorItemDef(
      id: 'lucky_cat',
      name: 'Mèo thần tài',
      desc: 'Chú mèo vẫy tay gọi khách đứng trên quầy.',
      emoji: '🐱',
      cost: 120,
    ),
    DecorItemDef(
      id: 'radio',
      name: 'Radio cassette',
      desc: 'Máy phát băng 2 loa gợi nhớ thập niên 90.',
      emoji: '📻',
      cost: 150,
    ),
  ];

  static TileThemeDef tileById(String id) => tileThemes.firstWhere(
        (t) => t.id == id,
        orElse: () => tileThemes.first,
      );
}
