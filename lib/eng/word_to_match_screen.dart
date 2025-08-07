import 'package:flutter/material.dart';
import '../data/eng_words.dart';

class WordToMatch extends StatefulWidget {
  const WordToMatch({super.key});

  @override
  WordToMatchState createState() => WordToMatchState();
}

class WordToMatchState extends State<WordToMatch> {
  static final List<double> successHistory = [];

  int currentIndex = 0;
  int correct = 0;
  int total = 0;
  late List<Map<String, String>> questions;
  late String correctAnswer;
  List<String> options = [];
  String? selectedOption;

  @override
  void initState() {
    super.initState();
    _generateQuestions();
    _loadQuestion();
  }

  void _generateQuestions() {
    questions = List<Map<String, String>>.from(engWordPairs)..shuffle();
    questions = questions.take(10).toList();
  }

  void _loadQuestion() {
    selectedOption = null;
    final item = questions[currentIndex];
    correctAnswer = item["meaning"]!;
    final word = item["word"]!;

    final incorrect =
        engWordPairs
            .where((e) => e["meaning"] != correctAnswer)
            .map((e) => e["meaning"]!)
            .toList()
          ..shuffle();

    options = [...incorrect.take(3), correctAnswer]..shuffle();
  }

  void _onOptionSelected(String selected) {
    if (selectedOption != null) return;

    setState(() {
      selectedOption = selected;
    });

    total++;
    final isCorrect = selected == correctAnswer;
    if (isCorrect) correct++;

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _next();
      }
    });
  }

  void _next() {
    if (currentIndex + 1 >= questions.length) {
      final success = (correct / total) * 100;
      successHistory.add(success);
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Game Over'),
          content: Text('Success rate: ${success.toStringAsFixed(1)}%'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } else {
      setState(() {
        currentIndex++;
        _loadQuestion();
      });
    }
  }

  Color _getOptionColor(String option) {
    if (selectedOption == null) return Colors.indigo;
    if (option == selectedOption && option != correctAnswer) return Colors.red;
    if (option == correctAnswer) return Colors.green;
    return Colors.indigo;
  }

  @override
  Widget build(BuildContext context) {
    final item = questions[currentIndex];
    final word = item["word"]!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('What is the best meaning for the word?'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'What is the best meaning for the word:\n"$word"',
                style: const TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ...options.map((option) {
                return GestureDetector(
                  onTap: () => _onOptionSelected(option),
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _getOptionColor(option).withOpacity(0.7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      option,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
