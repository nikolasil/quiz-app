import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/statistics.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import '../widgets/question_widget.dart';
import 'question_detail_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> questions = [];
  int currentQuestionIndex = 0;
  int round = 1;
  int questionsPerRound = 5;
  int correntAnswerCountInThisRound = 0;
  bool isInfoExpanded = false;


  Map<String, String> userAnswers = {};
  Statistics statistics = Statistics(wrongAnswers: {});

  @override
  void initState() {
    super.initState();
    _loadQuestions();
    _loadStatistics();
  }

  Future<void> _loadQuestions() async {
    ApiService apiService = ApiService();
    LocalStorageService localStorageService = LocalStorageService();

    List<Question> localQuestions = await localStorageService.loadQuestions();
    if (localQuestions.isNotEmpty) {
      setState(() {
        questions = localQuestions..shuffle();
      });
    } else {
      List<Question> fetchedQuestions = await apiService.fetchQuestions();
      setState(() {
        questions = fetchedQuestions..shuffle();
      });
      await localStorageService.saveQuestions(fetchedQuestions);
    }
  }

  Future<void> _loadStatistics() async {
    await statistics.loadStatistics();
    setState(() {});
  }

  void _onAnswerSelected(String selectedAnswer) {
    Question currentQuestion = questions[currentQuestionIndex];

    userAnswers[currentQuestion.id] = selectedAnswer;

    if (selectedAnswer == currentQuestion.correctAnswer) {
      setState(() {
        correntAnswerCountInThisRound++;
      });
    } else {
      setState(() {
        statistics.wrongAnswers[currentQuestion.id] =
            (statistics.wrongAnswers[currentQuestion.id] ?? 0) + 1;
      });
    }

    statistics.saveStatistics();

    if (currentQuestionIndex + 1 < questionsPerRound * round &&
        currentQuestionIndex + 1 < questions.length) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      _showRoundCompletedDialog();
    }
  }

  void _showRoundCompletedDialog() {
    List<Question> answeredQuestions =
        questions.where((q) => userAnswers.containsKey(q.id)).toList();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Round Completed'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                  'Your score: $correntAnswerCountInThisRound/${userAnswers.length}'),
              SizedBox(height: 16),
              Text('Review Questions:'),
              answeredQuestions.isNotEmpty
                  ? Column(
                      children: answeredQuestions.map((q) {
                        String? selectedOption = userAnswers[q.id];
                        bool isCorrect = selectedOption == q.correctAnswer;

                        return Column(
                          children: [
                            ListTile(
                              title: Text(
                                '${q.id}: ${q.questionText}',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Your Answer: $selectedOption',
                                    style: TextStyle(
                                      color:
                                          isCorrect ? Colors.green : Colors.red,
                                    ),
                                  ),
                                  if (!isCorrect)
                                    Text(
                                      'Correct Answer: ${q.correctAnswer}',
                                      style: TextStyle(color: Colors.green),
                                    ),
                                ],
                              ),
                              trailing: Icon(Icons.arrow_forward),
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
                            Divider(),
                          ],
                        );
                      }).toList(),
                    )
                  : Text(
                      'All questions answered correctly!',
                      style: TextStyle(color: Colors.green),
                    ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Continue'),
              onPressed: () {
                if (currentQuestionIndex + 1 < questions.length) {
                  setState(() {
                    round++;
                    correntAnswerCountInThisRound = 0;
                    currentQuestionIndex++;
                    userAnswers.clear();
                  });
                  Navigator.of(context).pop();
                } else {
                  _showAllQuestionsUsedDialog();
                }
              },
            ),
            TextButton(
              child: Text('Close'),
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

  void _showAllQuestionsUsedDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('All Questions answered!'),
          content: Text(
              'You have completed all the available questions. You can restart the quiz to redo the questions!'),
          actions: <Widget>[
            TextButton(
              child: Text('End quiz'),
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
          title: Text('Are you sure you want to exit?'),
          content: Text('If you exit now, your progress will be lost.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true); // Exit quiz
              },
              child: Text('Yes'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false); // Stay in quiz
              },
              child: Text('No'),
            ),
          ],
        );
      },
    );
    return shouldExit ?? false; // Return whether the user confirmed exit
  }
@override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('Quiz')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    Question currentQuestion = questions[currentQuestionIndex];

    return WillPopScope(
      onWillPop: _onWillPop, // Add WillPopScope to capture back button press
      child: Scaffold(
        appBar: AppBar(
          title: Text('Round $round'),
          backgroundColor: Colors.blueAccent,
          elevation: 4.0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Display question image if available
              currentQuestion.imageUrl != null
                  ? Image.network(
                      currentQuestion.imageUrl!,
                      height: 200,
                      fit: BoxFit.cover,
                    )
                  : Container(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  currentQuestion.questionText,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              Column(
                children: currentQuestion.options.map((option) {
                  return ElevatedButton(
                    onPressed: () => _onAnswerSelected(option),
                    child: Text(option),
                  );
                }).toList(),
              ),

              // Spacer to push the stats to the bottom of the screen
              Spacer(),

              // Collapsible Info
              GestureDetector(
                onTap: () {
                  setState(() {
                    isInfoExpanded = !isInfoExpanded;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  color: Colors.blueGrey.shade100,
                  child: Row(
                    children: [
                      Icon(
                        isInfoExpanded
                            ? Icons.expand_less
                            : Icons.expand_more,
                        color: Colors.blue,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Info',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),

              // The expanded info  content
              if (isInfoExpanded)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(
                        'Total Questions: ${questions.length}',
                        style: TextStyle(fontSize: 18),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Progress: ${currentQuestionIndex + 1}/${questionsPerRound * round}',
                        style: TextStyle(fontSize: 18),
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
