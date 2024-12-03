import 'question.dart';

class Round {
  final List<Question> questions;
  final int roundNumber;

  Round({
    required this.roundNumber,
    required this.questions,
  });
}
