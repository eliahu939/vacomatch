import 'package:flutter/material.dart';
import 'game_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = GameScreenState.successHistory;

    double totalSuccessRate = 0;
    if (history.isNotEmpty) {
      totalSuccessRate = history.reduce((a, b) => a + b) / history.length;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Success Rate History')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: history.isEmpty
            ? const Center(child: Text('No history yet. Play some games!'))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Success Rate: ${totalSuccessRate.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Past Games:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final rate = history[index];
                        return ListTile(
                          leading: Text('#${index + 1}'),
                          title: Text('${rate.toStringAsFixed(1)}%'),
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
