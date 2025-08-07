import 'package:flutter/material.dart';
import 'match_to_words_screen.dart';
import 'word_to_match_screen.dart';

class MatchCardsHistoryScreen extends StatelessWidget {
  const MatchCardsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final toWords = MatchToWordsState.successHistory;
    final toMeaning = WordToMatchState.successHistory;

    double toWordsRate = toWords.isEmpty
        ? 0
        : toWords.reduce((a, b) => a + b) / toWords.length;
    double toMeaningRate = toMeaning.isEmpty
        ? 0
        : toMeaning.reduce((a, b) => a + b) / toMeaning.length;

    return Scaffold(
      appBar: AppBar(title: const Text('MatchCards History')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Which word fits the explanation?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text('Success Rate: ${toWordsRate.toStringAsFixed(1)}%'),
            const SizedBox(height: 10),
            ...toWords
                .asMap()
                .entries
                .map(
                  (e) => ListTile(
                    leading: Text('#${e.key + 1}'),
                    title: Text('${e.value.toStringAsFixed(1)}%'),
                  ),
                )
                .toList(),
            const Divider(height: 30),
            const Text(
              'What is the meaning of the word?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text('Success Rate: ${toMeaningRate.toStringAsFixed(1)}%'),
            const SizedBox(height: 10),
            ...toMeaning
                .asMap()
                .entries
                .map(
                  (e) => ListTile(
                    leading: Text('#${e.key + 1}'),
                    title: Text('${e.value.toStringAsFixed(1)}%'),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    );
  }
}
