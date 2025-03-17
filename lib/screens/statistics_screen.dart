import 'package:flutter/material.dart';
import '../models/statistics.dart';
import '../models/question.dart';
import '../screens/question_detail_screen.dart';
import '../services/local_storage_service.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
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
    _initializeData();
  }

  Future<void> _initializeData() async {
    await statistics.loadStatistics();
    allQuestions = await LocalStorageService().loadQuestions();

    if (statistics.wrongAnswers.isEmpty && statistics.correctAnswers.isEmpty) {
      sortMode = 'unanswered';
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> _resetStatistics() async {
    setState(() => isResetting = true);

    await statistics.resetStatistics();

    setState(() {
      isResetting = false;
      sortMode = 'unanswered';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Statistics reset successfully'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  Future<void> _confirmResetStatistics() async {
    bool? confirm = await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: Text('Confirm Reset',
            style: Theme.of(context).textTheme.titleLarge),
        content: Text('Are you sure you want to reset all statistics?',
            style: Theme.of(context).textTheme.bodyMedium),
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
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
        backgroundColor: theme.colorScheme.primary,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildSortToggle(theme),
                Expanded(child: _buildStatisticsList(theme)),
                _buildResetButton(theme),
              ],
            ),
    );
  }

  Widget _buildSortToggle(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          style: TextButton.styleFrom(
            backgroundColor: theme.colorScheme.surfaceVariant,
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
            color: theme.colorScheme.onSurface,
          ),
          label: Text(
            sortMode == 'wrong'
                ? 'Sort: Most Wrongs'
                : sortMode == 'correct'
                    ? 'Sort: Most Corrects'
                    : 'Unanswered Questions',
            style: theme.textTheme.labelLarge,
          ),
        ),
      ),
    );
  }

  Widget _buildStatisticsList(ThemeData theme) {
    final sortedQuestions = _getSortedQuestions();
    return ListView.separated(
      itemCount: sortedQuestions.length,
      separatorBuilder: (context, index) => Divider(color: theme.dividerColor),
      itemBuilder: (context, index) {
        final question = sortedQuestions[index];
        final wrongCount = statistics.wrongAnswers[question.id] ?? 0;
        final correctCount = statistics.correctAnswers[question.id] ?? 0;

        return ListTile(
          title: Text(
            question.questionText,
            style: theme.textTheme.titleMedium,
          ),
          subtitle: Text(
            sortMode == 'unanswered'
                ? 'Unanswered'
                : 'Wrong answers: $wrongCount | Correct answers: $correctCount',
            style: theme.textTheme.bodySmall,
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QuestionDetailScreen(
                  question: question,
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildResetButton(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: _confirmResetStatistics,
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
        ),
        child: isResetting
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(
                'Reset Statistics',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
      ),
    );
  }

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
