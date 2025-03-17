import 'package:flutter/material.dart';
import '../models/question.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import 'quiz_screen.dart';
import 'statistics_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> allTags = [];
  List<String> selectedTags = [];

  @override
  void initState() {
    super.initState();
    _loadTags();
  }

  Future<void> _loadTags() async {
    ApiService apiService = ApiService();
    LocalStorageService localStorageService = LocalStorageService();

    List<Question> questions = await localStorageService.loadQuestions();
    if (questions.isEmpty) {
      questions = await apiService.fetchQuestions();
      await localStorageService.saveQuestions(questions);
    }

    Set<String> tagsSet = {};
    for (var q in questions) {
      tagsSet.addAll(q.tags);
    }

    setState(() {
      allTags = tagsSet.toList()..sort();
    });
  }

  void _showTagDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            bool allSelected = selectedTags.length == allTags.length;

            return AlertDialog(
              title: const Text('Select Categories'),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () {
                          setState(() {
                            if (allSelected) {
                              selectedTags.clear();
                            } else {
                              selectedTags = List.from(allTags);
                            }
                          });
                        },
                        icon: Icon(
                            allSelected ? Icons.remove_done : Icons.select_all),
                        label:
                            Text(allSelected ? "Deselect All" : "Select All"),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        shrinkWrap: true,
                        children: allTags.map((tag) {
                          return CheckboxListTile(
                            title: Text(tag),
                            value: selectedTags.contains(tag),
                            onChanged: (bool? value) {
                              setState(() {
                                if (value == true) {
                                  selectedTags.add(tag);
                                } else {
                                  selectedTags.remove(tag);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: selectedTags.isEmpty
                      ? null
                      : () {
                          Navigator.of(context).pop();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  QuizScreen(selectedTags: selectedTags),
                            ),
                          );
                        },
                  child: const Text('Start'),
                ),
              ],
            );
          },
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Multiple Choice Quiz"),
        backgroundColor: Colors.blueAccent,
        elevation: 4.0,
      ),
      body: Container(
        color: Colors.white,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome to the Quiz App!',
                  style: TextStyle(
                    fontSize: 34.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    letterSpacing: 2.0,
                    shadows: [
                      Shadow(
                        blurRadius: 5.0,
                        color: Colors.black.withOpacity(0.5),
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 50.0),
                ElevatedButton.icon(
                  onPressed: allTags.isEmpty ? null : _showTagDialog,
                  icon: const Icon(Icons.quiz, size: 30),
                  label: const Text(
                    "Start Quiz",
                    style: TextStyle(fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                        vertical: 18.0, horizontal: 50.0),
                    textStyle: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 6.0,
                    shadowColor: Colors.green.withOpacity(0.4),
                  ),
                ),
                const SizedBox(height: 30.0),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const StatisticsScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.bar_chart, size: 30),
                  label: const Text(
                    "Statistics",
                    style: TextStyle(fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(
                        vertical: 18.0, horizontal: 50.0),
                    textStyle: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    elevation: 6.0,
                    shadowColor: Colors.orange.withOpacity(0.4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
