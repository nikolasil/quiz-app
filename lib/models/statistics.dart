import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Statistics {
  final Map<String, int>
      wrongAnswers; // Key: question, Value: wrong attempt count

  Statistics({required this.wrongAnswers});

  // Load statistics from SharedPreferences
  Future<void> loadStatistics() async {
    final prefs = await SharedPreferences.getInstance();

    // Get the stored JSON string for wrong answers
    String? wrongAnswersJson = prefs.getString('wrongAnswers');

    if (wrongAnswersJson != null) {
      // Decode the JSON string back to a Map<String, int>
      Map<String, dynamic> decodedMap = json.decode(wrongAnswersJson);

      // Convert the decoded values to integers
      decodedMap.forEach((key, value) {
        wrongAnswers[key] = value as int;
      });
    }
  }

  // Save statistics to SharedPreferences
  Future<void> saveStatistics() async {
    final prefs = await SharedPreferences.getInstance();

    // Convert the wrongAnswers map to a JSON string
    String encoded = json.encode(wrongAnswers);

    // Save the encoded string to SharedPreferences
    await prefs.setString('wrongAnswers', encoded);
  }

  // Reset statistics
  Future<void> resetStatistics() async {
    final prefs = await SharedPreferences.getInstance();

    // Remove the stored data for wrong answers
    await prefs.remove('wrongAnswers');

    // Clear the local wrongAnswers map
    wrongAnswers.clear();
  }
}
