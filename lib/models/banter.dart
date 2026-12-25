import 'dart:math';

class Banter {
  final List<String> intro;
  final List<String> hurry;
  final List<String> correct;
  final List<String> wrong;
  final List<String> timeout;

  const Banter({
    this.intro = const [],
    this.hurry = const [],
    this.correct = const [],
    this.wrong = const [],
    this.timeout = const [],
  });

  factory Banter.fromJson(Map<String, dynamic> json) => Banter(
        intro: (json['intro'] as List).map((e) => e as String).toList(),
        hurry: (json['hurry'] as List).map((e) => e as String).toList(),
        correct: (json['correct'] as List).map((e) => e as String).toList(),
        wrong: (json['wrong'] as List).map((e) => e as String).toList(),
        timeout: (json['timeout'] as List).map((e) => e as String).toList(),
      );

  String pick(List<String> lines) =>
      lines.isEmpty ? '' : lines[Random().nextInt(lines.length)];
}
