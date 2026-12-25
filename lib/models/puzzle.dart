class Puzzle {
  final String id;
  final int tier;
  final String difficulty;
  final String scenarioTag;
  final String intentKey;
  final String customerName;
  final String customerEmoji;
  final String dialogue;
  final List<String> choices;
  final String correctItemId;
  final String explanation;
  final Map<String, String> wrongExplanations;

  const Puzzle({
    required this.id,
    required this.tier,
    required this.difficulty,
    required this.scenarioTag,
    required this.intentKey,
    required this.customerName,
    required this.customerEmoji,
    required this.dialogue,
    required this.choices,
    required this.correctItemId,
    required this.explanation,
    required this.wrongExplanations,
  });

  factory Puzzle.fromJson(Map<String, dynamic> json) {
    final customer = json['customer'] as Map<String, dynamic>;
    return Puzzle(
      id: json['id'] as String,
      tier: json['tier'] as int,
      difficulty: json['difficulty'] as String,
      scenarioTag: json['scenarioTag'] as String,
      intentKey: json['intentKey'] as String,
      customerName: customer['name'] as String,
      customerEmoji: customer['emoji'] as String,
      dialogue: json['dialogue'] as String,
      choices: (json['choices'] as List).map((e) => e as String).toList(),
      correctItemId: json['correctItemId'] as String,
      explanation: json['explanation'] as String,
      wrongExplanations: (json['wrongExplanations'] as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, v as String)),
    );
  }
}
