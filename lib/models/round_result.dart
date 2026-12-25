import 'puzzle.dart';

class RoundResult {
  final Puzzle puzzle;
  final String? chosenItemId;
  final bool correct;
  final int points;

  const RoundResult({
    required this.puzzle,
    this.chosenItemId,
    required this.correct,
    required this.points,
  });

  bool get timedOut => chosenItemId == null;
}
