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
    'puzzles_t0_easy.json',
    'puzzles_t0_medium.json',
    'puzzles_t0_hard.json',
    'puzzles_t1_easy.json',
    'puzzles_t1_medium.json',
    'puzzles_t1_hard.json',
    'puzzles_t2_easy.json',
    'puzzles_t2_medium.json',
    'puzzles_t2_hard.json',
    'puzzles_t3_easy.json',
    'puzzles_t3_medium.json',
    'puzzles_t3_hard.json',
    'puzzles_t4_easy.json',
    'puzzles_t4_medium.json',
    'puzzles_t4_hard.json',
  ];

  static String _baseDir(String lang) =>
      lang == 'en' ? 'assets/data_en' : 'assets/data';

  static Future<GameData> load({String lang = 'vi'}) async {
    final base = _baseDir(lang);
    final itemsRaw = await rootBundle.loadString('$base/items.json');
    final items = (jsonDecode(itemsRaw)['items'] as List)
        .map((e) => Item.fromJson(e as Map<String, dynamic>))
        .toList();

    final puzzles = <Puzzle>[];
    for (final name in _puzzleFiles) {
      final raw = await rootBundle.loadString('$base/$name');
      final list = jsonDecode(raw)['puzzles'] as List;
      puzzles.addAll(
          list.map((e) => Puzzle.fromJson(e as Map<String, dynamic>)));
    }
    final banterRaw = await rootBundle.loadString('$base/banter.json');
    final banter = Banter.fromJson(jsonDecode(banterRaw));
    return GameData(items, puzzles, banter: banter);
  }
}
