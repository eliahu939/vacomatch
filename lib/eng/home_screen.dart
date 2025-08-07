import 'package:flutter/material.dart';
import 'game_screen.dart';
import 'history_screen.dart';
import 'match_cards_history_screen.dart';
import 'match_to_words_screen.dart';
import 'word_to_match_screen.dart';
import '../screens/home_screen.dart'; // וודא שהנתיב נכון לקובץ הבית העברי

class EngHomeScreen extends StatefulWidget {
  const EngHomeScreen({super.key});

  @override
  State<EngHomeScreen> createState() => _EngHomeScreenState();
}

class _EngHomeScreenState extends State<EngHomeScreen> {
  String selectedGrid = '4 x 2';

  final Map<String, int> gridToPairs = {'4 x 2': 4, '4 x 4': 8, '4 x 6': 12};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VocaMatch (English)'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Game History'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HistoryScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.history_toggle_off),
              title: const Text('Match Cards History'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MatchCardsHistoryScreen(),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Switch to Hebrew'),
              onTap: () {
                Navigator.pop(context); // סוגר את התפריט
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Select grid size:', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: gridToPairs.keys.map((grid) {
                final isSelected = selectedGrid == grid;
                return ChoiceChip(
                  label: Text(grid),
                  selected: isSelected,
                  onSelected: (bool selected) {
                    setState(() {
                      selectedGrid = grid;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 36),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        GameScreen(pairsCount: gridToPairs[selectedGrid]!),
                  ),
                );
              },
              child: const Text('Play Word-Meaning Matching'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WordToMatch()),
                );
              },
              child: const Text('Play Meaning to Word'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MatchToWords()),
                );
              },
              child: const Text('Play Word to Meaning'),
            ),
          ],
        ),
      ),
    );
  }
}
