import 'package:flutter/material.dart';
import 'game_screen.dart';
import 'history_screen.dart';
import 'match_cards_history_screen.dart';
import 'match_to_words_screen.dart';
import '../data/words.dart';
import 'word_to_match_screen.dart';

// הוסף כאן את הייבוא למסך הבית באנגלית
import '../eng/home_screen.dart'; // וודא שהנתיב נכון

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedGrid = '4 x 2';

  final Map<String, int> gridToPairs = {
    '4 x 2': 4, // 4 pairs → 8 cards
    '4 x 4': 8, // 8 pairs → 16 cards
    '4 x 6': 12, // 12 pairs → 24 cards
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VocaMatch'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(color: Colors.indigo),
                    child: Text(
                      'Menu',
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ),
                  // WORD LIST ON TOP
                  ListTile(
                    title: const Text('Word List'),
                    onTap: () {
                      Navigator.pop(context);
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Words'),
                          content: SizedBox(
                            width: double.maxFinite,
                            child: ListView(
                              children: wordPairs
                                  .map(
                                    (e) =>
                                        Text('${e["word"]} — ${e["meaning"]}'),
                                  )
                                  .toList(),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const Divider(),

                  // CARD GAME HISTORY
                  ListTile(
                    title: const Text('Success History (Cards Game)'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HistoryScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(),

                  // MATCHCARDS HISTORY
                  ListTile(
                    title: const Text('MatchCards History'),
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

                  // TWO MATCH MODES
                  ListTile(
                    title: const Text('Match "מה המילה הכי מתאימה להסבר"'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MatchToWords()),
                      );
                    },
                  ),
                  ListTile(
                    title: const Text('Match "מה ההסבר הכי מתאים למילה"'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const WordToMatch()),
                      );
                    },
                  ),
                ],
              ),
            ),

            // ======= כפתור לשינוי שפה בתחתית ה-Drawer =======
            Container(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context); // סוגר את התפריט
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const EngHomeScreen()),
                  );
                },
                icon: const Icon(Icons.language),
                label: const Text('Switch to English Home'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
            ),
          ],
        ),
      ),

      // CENTERED CONTENT
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Cards Layout:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: selectedGrid,
              items: gridToPairs.keys.map((grid) {
                return DropdownMenuItem<String>(value: grid, child: Text(grid));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedGrid = value;
                  });
                }
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                final pairsCount = gridToPairs[selectedGrid]!;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GameScreen(pairsCount: pairsCount),
                  ),
                );
              },
              child: const Text('Start Cards Game'),
            ),
          ],
        ),
      ),
    );
  }
}
