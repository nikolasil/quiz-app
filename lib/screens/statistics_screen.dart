import 'package:flutter/material.dart';
import '../models/statistics.dart';
import '../models/question.dart';
import '../screens/question_detail_screen.dart';
import '../services/local_storage_service.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  _StatisticsScreenState createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  Statistics statistics = Statistics(wrongAnswers: {}, correctAnswers: {});
  List<Question> allQuestions = [];
  bool isResetting = false;
  bool isLoading = true;
  String sortMode = 'wrong'; // Default sorting mode

  @override
  void initState() {
    super.initState();
    _loadStatistics();
    _loadQuestions();
  }

  Future<void> _loadStatistics() async {
    await statistics.loadStatistics();

    // If there are no wrong answers, default to unanswered mode
    if (statistics.wrongAnswers.isEmpty) {
      sortMode = 'unanswered';
    }

    setState(() {});
  }

  Future<void> _loadQuestions() async {
    allQuestions = await LocalStorageService().loadQuestions();
    setState(() {
      isLoading = false;
    });
  }

  Future<void> _resetStatistics() async {
    setState(() {
      isResetting = true;
    });

    await statistics.resetStatistics();

    setState(() {
      isResetting = false;
      sortMode = 'unanswered'; // <-- Switch to unanswered mode after reset
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Statistics reset successfully')),
    );
  }

  Future<void> _confirmResetStatistics() async {
    bool? confirm = await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Reset'),
        content: const Text('Are you sure you want to reset all statistics?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _resetStatistics();
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasData = statistics.wrongAnswers.isNotEmpty ||
        statistics.correctAnswers.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistics')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          if (sortMode == 'wrong') {
                            sortMode = 'correct';
                          } else if (sortMode == 'correct') {
                            sortMode = 'unanswered';
                          } else {
                            sortMode = 'wrong';
                          }
                        });
                      },
                      icon: Icon(
                        sortMode == 'wrong'
                            ? Icons.error
                            : sortMode == 'correct'
                                ? Icons.check_circle
                                : Icons.help_outline,
                        color: Colors.black,
                      ),
                      label: Text(
                        sortMode == 'wrong'
                            ? 'Sort: Most Wrongs'
                            : sortMode == 'correct'
                                ? 'Sort: Most Corrects'
                                : 'Unanswered Questions',
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _getSortedQuestions().length,
                    itemBuilder: (context, index) {
                      Question question = _getSortedQuestions()[index];
                      int wrongCount =
                          statistics.wrongAnswers[question.id] ?? 0;
                      int correctCount =
                          statistics.correctAnswers[question.id] ?? 0;

                      return Column(
                        children: [
                          ListTile(
                            title: Text(
                              question.questionText,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              sortMode == 'unanswered'
                                  ? 'Unanswered'
                                  : 'Wrong answers: $wrongCount | Correct answers: $correctCount',
                            ),
                            onTap: () async {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => QuestionDetailScreen(
                                    question: question,
                                  ),
                                ),
                              );
                            },
                          ),
                          const Divider(),
                        ],
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    onPressed: _confirmResetStatistics,
                    child: isResetting
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Reset Statistics'),
                  ),
                ),
              ],
            ),
    );
  }

  /// Get sorted list of questions based on the mode
  List<Question> _getSortedQuestions() {
    if (sortMode == 'unanswered') {
      return allQuestions
          .where((q) =>
              !statistics.correctAnswers.containsKey(q.id) &&
              !statistics.wrongAnswers.containsKey(q.id))
          .toList();
    }

    final ids = {
      ...statistics.wrongAnswers.keys,
      ...statistics.correctAnswers.keys,
    };

    List<Question> questions =
        allQuestions.where((q) => ids.contains(q.id)).toList();

    if (sortMode == 'wrong') {
      questions.sort((a, b) => (statistics.wrongAnswers[b.id] ?? 0)
          .compareTo(statistics.wrongAnswers[a.id] ?? 0));
    } else if (sortMode == 'correct') {
      questions.sort((a, b) => (statistics.correctAnswers[b.id] ?? 0)
          .compareTo(statistics.correctAnswers[a.id] ?? 0));
    }

    return questions;
  }
}
