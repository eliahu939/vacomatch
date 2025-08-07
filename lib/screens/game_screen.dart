import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../data/words.dart';

class GameScreen extends StatefulWidget {
  final int pairsCount; // number of word pairs (each pair = 2 cards)

  const GameScreen({Key? key, required this.pairsCount}) : super(key: key);

  @override
  State<GameScreen> createState() => GameScreenState();
}

class GameScreenState extends State<GameScreen> {
  List<Map<String, dynamic>> tiles = [];
  List<int> matched = [];
  List<int> selected = [];

  int totalAttempts = 0;
  int correctMatches = 0;

  static GameScreenState? _instance;
  static final List<double> successHistory = [];

  static double get successRate {
    if (_instance == null || _instance!.totalAttempts == 0) return 0;
    return (_instance!.correctMatches / _instance!.totalAttempts) * 100;
  }

  @override
  void initState() {
    super.initState();
    _instance = this;
    _prepareGame();
  }

  void _prepareGame() {
    final List<Map<String, dynamic>> cards = [];
    final pairs = wordPairs.take(widget.pairsCount).toList();

    for (var pair in pairs) {
      cards.add({
        "text": pair["word"],
        "id": pair["word"],
        "isWord": true,
        "state": "normal",
      });
      cards.add({
        "text": pair["meaning"],
        "id": pair["word"],
        "isWord": false,
        "state": "normal",
      });
    }

    cards.shuffle(Random());
    tiles = cards;
  }

  void _onTap(int index) {
    if (matched.contains(index)) return;

    // Tap again to unselect
    if (selected.contains(index)) {
      setState(() {
        selected.remove(index);
      });
      return;
    }

    // Don't allow more than two selected
    if (selected.length == 2) return;

    setState(() {
      selected.add(index);
    });

    if (selected.length == 2) {
      totalAttempts++;
      final a = tiles[selected[0]];
      final b = tiles[selected[1]];
      final isMatch = a["id"] == b["id"] && a["isWord"] != b["isWord"];

      if (isMatch) {
        correctMatches++;

        setState(() {
          tiles[selected[0]]["state"] = "correct";
          tiles[selected[1]]["state"] = "correct";
          matched.addAll(selected);
          selected.clear();
        });

        // Game finished
        if (matched.length == tiles.length) {
          Future.delayed(const Duration(milliseconds: 500), () {
            successHistory.add(successRate);
            if (mounted) {
              Navigator.of(context).pop(); // go back to home screen
              // You can also show a dialog with success rate here if you want
            }
          });
        }
      } else {
        setState(() {
          tiles[selected[0]]["state"] = "wrong";
          tiles[selected[1]]["state"] = "wrong";
        });

        Future.delayed(const Duration(milliseconds: 300), () {
          setState(() {
            tiles[selected[0]]["state"] = "normal";
            tiles[selected[1]]["state"] = "normal";
            selected.clear();
          });
        });
      }
    }
  }

  Color _getCardColor(int i) {
    if (matched.contains(i)) return Colors.transparent;
    if (tiles[i]["state"] == "correct") return Colors.green;
    if (tiles[i]["state"] == "wrong") return Colors.red.shade300;
    if (selected.contains(i)) return Colors.indigo.shade300;
    return const Color.fromARGB(255, 102, 113, 178);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Match the Word to Its Meaning')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.builder(
          itemCount: tiles.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, // fixed 4 cards per row
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1,
          ),
          itemBuilder: (_, i) {
            final card = tiles[i];
            final isMatched = matched.contains(i);

            return GestureDetector(
              onTap: () => _onTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: _getCardColor(i),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: isMatched
                    ? const SizedBox.shrink()
                    : Text(
                        card["text"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            );
          },
        ),
      ),
    );
  }
}
