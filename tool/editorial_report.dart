// Báo cáo biên tập kho câu đố: phân bổ theo đáp án, intentKey,
// bối cảnh, độ khó — để rà nhóm bị lặp.
// Chạy: dart run tool/editorial_report.dart
import 'dart:convert';
import 'dart:io';

void main() {
  final dataDir = Directory('assets/data');
  final itemsFile = File('assets/data/items.json');
  final items = (jsonDecode(itemsFile.readAsStringSync())['items'] as List)
      .cast<Map<String, dynamic>>();
  final nameById = {
    for (final i in items) i['id'] as String: i['name'] as String
  };

  final puzzles = <Map<String, dynamic>>[];
  for (final f in dataDir.listSync().whereType<File>()) {
    if (!f.path.contains('puzzles_')) continue;
    final list = jsonDecode(f.readAsStringSync())['puzzles'] as List;
    puzzles.addAll(list.cast<Map<String, dynamic>>());
  }

  void section(String title, Map<String, int> counts) {
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    stdout.writeln('\n== $title ==');
    for (final e in sorted) {
      stdout.writeln('${e.value.toString().padLeft(4)}  ${e.key}');
    }
  }

  stdout.writeln('TỔNG: ${puzzles.length} câu');

  final byAnswer = <String, int>{};
  final byScenario = <String, int>{};
  final byDifficulty = <String, int>{};
  final byTier = <String, int>{};
  final byIntent = <String, int>{};
  for (final p in puzzles) {
    final answer = nameById[p['correctItemId']] ?? p['correctItemId'];
    byAnswer[answer] = (byAnswer[answer] ?? 0) + 1;
    byScenario[p['scenarioTag'] as String] =
        (byScenario[p['scenarioTag'] as String] ?? 0) + 1;
    byDifficulty[p['difficulty'] as String] =
        (byDifficulty[p['difficulty'] as String] ?? 0) + 1;
    byTier['tier ${p['tier']}'] = (byTier['tier ${p['tier']}'] ?? 0) + 1;
    byIntent[p['intentKey'] as String] = (byIntent[p['intentKey'] as String] ?? 0) + 1;
  }

  section('THEO ĐÁP ÁN', byAnswer);
  section('THEO BỐI CẢNH', byScenario);
  section('THEO ĐỘ KHÓ', byDifficulty);
  section('THEO TIER', byTier);

  final intentGroups = <String, List<String>>{};
  for (final p in puzzles) {
    final key = p['intentKey'] as String;
    intentGroups.putIfAbsent(key, () => []).add(p['id'] as String);
  }
  stdout.writeln('\n== INTENTKEY TRÙNG NHAU (cùng nhu cầu — cần khác vỏ) ==');
  for (final e in intentGroups.entries) {
    if (e.value.length > 1) {
      stdout.writeln('${e.key}: ${e.value.join(', ')}');
    }
  }
}
