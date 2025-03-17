import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Statistics {
  final Map<String, int>
      wrongAnswers; // Key: question, Value: wrong attempt count
  final Map<String, int>
      correctAnswers; // Key: question, Value: correct attempt count

  Statistics({required this.wrongAnswers, required this.correctAnswers});

  // Load statistics from SharedPreferences
  Future<void> loadStatistics() async {
    final prefs = await SharedPreferences.getInstance();

    // Load wrong answers
    String? wrongAnswersJson = prefs.getString('wrongAnswers');
    if (wrongAnswersJson != null) {
      Map<String, dynamic> decodedMap = json.decode(wrongAnswersJson);
      decodedMap.forEach((key, value) {
        wrongAnswers[key] = value as int;
      });
    }

    // Load correct answers
    String? correctAnswersJson = prefs.getString('correctAnswers');
    if (correctAnswersJson != null) {
      Map<String, dynamic> decodedMap = json.decode(correctAnswersJson);
      decodedMap.forEach((key, value) {
        correctAnswers[key] = value as int;
      });
    }
  }

  // Save statistics to SharedPreferences
  Future<void> saveStatistics() async {
    final prefs = await SharedPreferences.getInstance();

    // Encode wrongAnswers and correctAnswers as JSON strings
    String wrongEncoded = json.encode(wrongAnswers);
    String correctEncoded = json.encode(correctAnswers);

    await prefs.setString('wrongAnswers', wrongEncoded);
    await prefs.setString('correctAnswers', correctEncoded);
  }

  // Reset statistics
  Future<void> resetStatistics() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('wrongAnswers');
    await prefs.remove('correctAnswers');

    wrongAnswers.clear();
    correctAnswers.clear();
  }

  // Increment wrong answer for a specific question
  void incrementWrong(String question) {
    wrongAnswers.update(question, (value) => value + 1, ifAbsent: () => 1);
  }

  // Increment correct answer for a specific question
  void incrementCorrect(String question) {
    correctAnswers.update(question, (value) => value + 1, ifAbsent: () => 1);
  }
}
