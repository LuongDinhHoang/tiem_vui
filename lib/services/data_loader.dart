import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/banter.dart';
import '../models/item.dart';
import '../models/puzzle.dart';

class GameData {
  final List<Item> items;
  final List<Puzzle> puzzles;
  final Banter banter;

  const GameData(this.items, this.puzzles, {this.banter = const Banter()});

  Item itemById(String id) => items.firstWhere((i) => i.id == id);
}

class DataLoader {
  static const _puzzleFiles = [
    'assets/data/puzzles_t0_easy.json',
    'assets/data/puzzles_t0_medium.json',
    'assets/data/puzzles_t0_hard.json',
    'assets/data/puzzles_t1_easy.json',
    'assets/data/puzzles_t1_medium.json',
    'assets/data/puzzles_t1_hard.json',
    'assets/data/puzzles_t2_easy.json',
    'assets/data/puzzles_t2_medium.json',
    'assets/data/puzzles_t2_hard.json',
    'assets/data/puzzles_t3_easy.json',
    'assets/data/puzzles_t3_medium.json',
    'assets/data/puzzles_t3_hard.json',
  ];

  static Future<GameData> load() async {
    final itemsRaw = await rootBundle.loadString('assets/data/items.json');
    final items = (jsonDecode(itemsRaw)['items'] as List)
        .map((e) => Item.fromJson(e as Map<String, dynamic>))
        .toList();

    final puzzles = <Puzzle>[];
    for (final path in _puzzleFiles) {
      final raw = await rootBundle.loadString(path);
      final list = jsonDecode(raw)['puzzles'] as List;
      puzzles.addAll(
          list.map((e) => Puzzle.fromJson(e as Map<String, dynamic>)));
    }
    final banterRaw = await rootBundle.loadString('assets/data/banter.json');
    final banter = Banter.fromJson(jsonDecode(banterRaw));
    return GameData(items, puzzles, banter: banter);
  }
}
