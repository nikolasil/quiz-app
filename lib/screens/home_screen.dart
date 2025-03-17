import 'package:flutter/material.dart';
import '../models/question.dart';
import '../services/api_service.dart';
import '../services/local_storage_service.dart';
import 'quiz_screen.dart';
import 'statistics_screen.dart';
import 'settings_screen.dart';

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
    final apiService = ApiService();
    final localStorageService = LocalStorageService();

    List<Question> questions = await localStorageService.loadQuestions();
    if (questions.isEmpty) {
      questions = await apiService.fetchQuestions();
      await localStorageService.saveQuestions(questions);
    }

    final tagsSet = <String>{};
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
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, localSetState) {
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
                          localSetState(() {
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
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView(
                        children: allTags.map((tag) {
                          return CheckboxListTile(
                            title: Text(tag),
                            value: selectedTags.contains(tag),
                            onChanged: (bool? value) {
                              localSetState(() {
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
                    Navigator.of(dialogContext).pop();
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: selectedTags.isEmpty
                      ? null
                      : () {
                          Navigator.of(dialogContext).pop();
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
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Multiple Choice Quiz"),
        elevation: 4.0,
        backgroundColor: theme.colorScheme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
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
                  color: theme.textTheme.headlineLarge?.color,
                  letterSpacing: 2.0,
                  shadows: [
                    Shadow(
                      blurRadius: 5.0,
                      color: isDark
                          ? Colors.black.withOpacity(0.7)
                          : Colors.grey.withOpacity(0.5),
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50.0),
              _buildButton(
                label: "Start Quiz",
                icon: Icons.quiz,
                color: Colors.green,
                onPressed: allTags.isEmpty ? null : _showTagDialog,
              ),
              const SizedBox(height: 30.0),
              _buildButton(
                label: "Statistics",
                icon: Icons.bar_chart,
                color: Colors.orange,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StatisticsScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback? onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 30),
      label: Text(
        label,
        style: const TextStyle(fontSize: 20),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 50.0),
        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 6.0,
        shadowColor: color.withOpacity(0.4),
      ),
    );
  }
}
