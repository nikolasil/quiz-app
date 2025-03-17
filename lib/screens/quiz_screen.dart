import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/statistics.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import '../screens/question_detail_screen.dart';

class QuizScreen extends StatefulWidget {
  final List<String> selectedTags;

  const QuizScreen({super.key, required this.selectedTags});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> questions = [];
  int currentQuestionIndex = 0;
  int round = 1;
  int questionsPerRound = 5;
  int correctAnswerCountInThisRound = 0;
  bool isInfoExpanded = false;
  int totalRounds = 1;
  bool buttonsDisabled = false;
  bool showHint = false;

  Map<String, String> userAnswers = {};
  Statistics statistics = Statistics(wrongAnswers: {}, correctAnswers: {});

  @override
  void initState() {
    super.initState();
    _loadQuestions();
    _loadStatistics();
  }

  void _loadQuestions() async {
    ApiService apiService = ApiService();
    LocalStorageService localStorageService = LocalStorageService();

    List<Question> localQuestions = await localStorageService.loadQuestions();
    List<Question> fetchedQuestions = [];

    if (localQuestions.isNotEmpty) {
      fetchedQuestions = localQuestions;
    } else {
      fetchedQuestions = await apiService.fetchQuestions();
      await localStorageService.saveQuestions(fetchedQuestions);
    }

    List<Question> filteredQuestions = fetchedQuestions.where((q) {
      return q.tags.any((tag) => widget.selectedTags.contains(tag));
    }).toList();

    setState(() {
      questions = filteredQuestions..shuffle();
      totalRounds = (questions.length / questionsPerRound).ceil();
    });
  }

  Future<void> _loadStatistics() async {
    await statistics.loadStatistics();
    setState(() {});
  }

  void _onAnswerSelected(String selectedAnswer) {
    if (buttonsDisabled) return;

    setState(() {
      buttonsDisabled = true;
    });

    Question currentQuestion = questions[currentQuestionIndex];
    userAnswers[currentQuestion.id] = selectedAnswer;

    if (selectedAnswer == currentQuestion.correctAnswer) {
      correctAnswerCountInThisRound++;
      statistics.correctAnswers[currentQuestion.id] =
          (statistics.correctAnswers[currentQuestion.id] ?? 0) + 1;
    } else {
      statistics.wrongAnswers[currentQuestion.id] =
          (statistics.wrongAnswers[currentQuestion.id] ?? 0) + 1;
    }

    statistics.saveStatistics();

    Future.delayed(const Duration(milliseconds: 300), () {
      if (currentQuestionIndex + 1 < questionsPerRound * round &&
          currentQuestionIndex + 1 < questions.length) {
        setState(() {
          currentQuestionIndex++;
          buttonsDisabled = false;
          showHint = false;
        });
      } else {
        _showRoundCompletedDialog();
      }
    });
  }

  void _showRoundCompletedDialog() {
    List<Question> answeredQuestions =
        questions.where((q) => userAnswers.containsKey(q.id)).toList();

    bool isLastRound = round >= totalRounds;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(isLastRound ? 'Quiz Completed' : 'Round Completed'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                    'Your score: $correctAnswerCountInThisRound/${answeredQuestions.length}'),
                const SizedBox(height: 16),
                const Text('Review Questions:'),
                ...answeredQuestions.map((q) {
                  String? selectedOption = userAnswers[q.id];
                  bool isCorrect = selectedOption == q.correctAnswer;

                  return Column(
                    children: [
                      ListTile(
                        title: Text(
                          '${q.id}: ${q.questionText}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your Answer: $selectedOption',
                              style: TextStyle(
                                color: isCorrect
                                    ? Colors.green
                                    : Theme.of(context).colorScheme.error,
                              ),
                            ),
                            if (!isCorrect)
                              Text(
                                'Correct Answer: ${q.correctAnswer}',
                                style: TextStyle(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                          ],
                        ),
                        trailing: const Icon(Icons.arrow_forward),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => QuestionDetailScreen(
                                question: q,
                                selectedOption:
                                    !isCorrect ? selectedOption : null,
                              ),
                            ),
                          );
                        },
                      ),
                      const Divider(),
                    ],
                  );
                }),
              ],
            ),
          ),
          actions: <Widget>[
            if (!isLastRound)
              TextButton(
                child: const Text('Continue'),
                onPressed: () {
                  setState(() {
                    round++;
                    correctAnswerCountInThisRound = 0;
                    currentQuestionIndex++;
                    userAnswers.clear();
                    buttonsDisabled = false;
                    showHint = false;
                  });
                  Navigator.of(context).pop();
                },
              ),
            TextButton(
              child: const Text('End Quiz'),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<bool> _onWillPop() async {
    bool? shouldExit = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Are you sure you want to exit?'),
          content: const Text('If you exit now, your progress will be lost.'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Yes'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('No'),
            ),
          ],
        );
      },
    );
    return shouldExit ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    Question currentQuestion = questions[currentQuestionIndex];

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Round $round'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (currentQuestion.imageUrl != null)
                Image.network(
                  currentQuestion.imageUrl!,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  currentQuestion.questionText,
                  style: theme.textTheme.headlineSmall,
                ),
              ),
              Column(
                children: [
                  ...currentQuestion.options.map((option) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: colorScheme.onPrimary,
                          minimumSize: const Size.fromHeight(48),
                        ),
                        onPressed: buttonsDisabled
                            ? null
                            : () => _onAnswerSelected(option),
                        child: Text(option),
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.lightbulb_outline),
                    label: const Text("Show Hint"),
                    onPressed: () {
                      setState(() {
                        showHint = !showHint;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.secondary,
                      foregroundColor: colorScheme.onSecondary,
                    ),
                  ),
                  if (showHint && currentQuestion.hint != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Container(
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline,
                                color: Colors.orange),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                currentQuestion.hint!,
                                style: theme.textTheme.bodyLarge,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isInfoExpanded = !isInfoExpanded;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isInfoExpanded ? Icons.expand_less : Icons.expand_more,
                        color: colorScheme.secondary,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Info',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
              if (isInfoExpanded)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(
                        'Total Questions: ${questions.length}',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Progress: ${currentQuestionIndex + 1}/${questions.length}',
                        style: theme.textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
