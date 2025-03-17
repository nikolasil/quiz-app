import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/question.dart';

class LocalStorageService {
  Future<void> saveQuestions(List<Question> questions) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String encodedQuestions =
        json.encode(questions.map((q) => q.toJson()).toList());
    await prefs.setString('questions', encodedQuestions);
  }

  Future<List<Question>> loadQuestions() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? encodedQuestions = prefs.getString('questions');

    if (encodedQuestions != null) {
      List<dynamic> decodedQuestions = json.decode(encodedQuestions);
      return decodedQuestions.map((json) => Question.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  static Future<void> saveThemePreference(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDark);
  }

  static Future<bool?> getThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isDarkMode');
  }
}
