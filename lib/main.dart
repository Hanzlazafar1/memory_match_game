import 'dart:async';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:confetti/confetti.dart';

void main() {
  runApp(const MemoryMatchApp());
}

class MemoryMatchApp extends StatefulWidget {
  const MemoryMatchApp({super.key});

  @override
  State<MemoryMatchApp> createState() => _MemoryMatchAppState();
}

class _MemoryMatchAppState extends State<MemoryMatchApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
      _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Memory Match Deluxe',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        fontFamily: 'Poppins',
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        fontFamily: 'Poppins',
        brightness: Brightness.dark,
      ),
      home: const SplashScreen(),
    );
  }
}

//
// ✅ 1️⃣ Splash Screen
//
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2575FC),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/logo.png",
              height: MediaQuery.of(context).size.width * 0.3, // 30% of screen width
            )
                .animate()
                .fadeIn(duration: 800.ms)
                .scaleXY(begin: 0.8, end: 1.0, duration: 800.ms),
            const SizedBox(height: 20),
            const Text(
              "Memory Match Deluxe",
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(duration: 1200.ms).slideY(begin: 0.3, end: 0),
            const SizedBox(height: 40),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}

//
// ✅ 2️⃣ Welcome Screen
//
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Welcome to",
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Memory Match Deluxe",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 1000.ms)
                    .shimmer(duration: 1500.ms),
                const SizedBox(height: 40),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    elevation: 10,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              HomePage(onToggleTheme: () {})), // keep same theme
                    );
                  },
                  icon: const Icon(Icons.play_arrow_rounded, size: 28),
                  label: const Text(
                    "Let's Start",
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ).animate().fadeIn(duration: 800.ms).scale(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//
// ✅ 3️⃣ HomePage (Difficulty Selection)
//
enum Difficulty { easy, medium, hard }

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const HomePage({super.key, required this.onToggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Difficulty _difficulty = Difficulty.easy;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Memory Match Deluxe",
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 6,
      ),
      body: AnimatedContainer(
        duration: const Duration(seconds: 3),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF353339), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Choose Your Challenge',
                  style: TextStyle(color: Colors.white70, fontSize: 20),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildDifficultyChip(Difficulty.easy, Colors.green),
                    _buildDifficultyChip(Difficulty.medium, Colors.orange),
                    _buildDifficultyChip(Difficulty.hard, Colors.redAccent),
                  ],
                ),
                const SizedBox(height: 40),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    elevation: 8,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GamePage(difficulty: _difficulty),
                      ),
                    );
                  },
                  icon: const Icon(Icons.play_arrow_rounded, size: 30),
                  label: const Text(
                    "Start Game",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ).animate().fadeIn(duration: 800.ms).scale(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyChip(Difficulty d, Color color) {
    return ChoiceChip(
      label: Text(d.name.toUpperCase(),
          style:
          const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      selected: _difficulty == d,
      onSelected: (_) => setState(() => _difficulty = d),
      selectedColor: color,
      backgroundColor: color.withOpacity(0.4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}

//
// ✅ 4️⃣ Game Page (same as before)
//
class CardModel {
  final int id;
  final String content;
  bool isFaceUp;
  bool isMatched;
  CardModel({
    required this.id,
    required this.content,
    this.isFaceUp = false,
    this.isMatched = false,
  });
}

class GamePage extends StatefulWidget {
  final Difficulty difficulty;
  const GamePage({super.key, required this.difficulty});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late List<CardModel> _cards;
  CardModel? _firstSelected;
  CardModel? _secondSelected;
  bool _busy = false;
  bool _running = false;
  bool _hintUsed = false;
  int _moves = 0;
  int _secondsElapsed = 0;
  Timer? _timer;
  final ConfettiController _confettiController =
  ConfettiController(duration: const Duration(seconds: 3));
  final AudioPlayer _audioPlayer = AudioPlayer(); // used only for background in previous version
  final AudioPlayer _bgMusic = AudioPlayer(); // persistent bg music player
  late SharedPreferences _prefs;

  static const List<String> _emojiPool = [
    '🐶','🐱','🐻','🐼','🦁','🐸','🐔','🦄','🐝','🐙','🍎','🍩',
    '🚗','🚀','🎮','🎵','💎','⚡','🎲','❤️'
  ];

  @override
  void initState() {
    super.initState();
    _setupGame();
    _loadPrefs();
    _playBackgroundMusic();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _bgMusic.stop();
    _bgMusic.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _loadPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }

  void _setupGame() {
    int pairs = widget.difficulty == Difficulty.easy
        ? 6
        : widget.difficulty == Difficulty.medium
        ? 8
        : 12;
    final random = Random();
    final chosen = List.generate(
      pairs,
          (_) => _emojiPool[random.nextInt(_emojiPool.length)],
    );
    _cards = [
      for (final e in chosen)
        ...[CardModel(id: e.hashCode, content: e), CardModel(id: e.hashCode, content: e)]
    ]..shuffle();

    _moves = 0;
    _secondsElapsed = 0;
    _hintUsed = false;
    _busy = false;
    _firstSelected = null;
    _secondSelected = null;
    _timer?.cancel();
    _running = false;
  }

  void _startTimer() {
    if (_running) return;
    _running = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _secondsElapsed++);
    });
  }

  // --- NEW robust playSound ---
  // Use a short-lived AudioPlayer per effect to avoid reuse conflicts.
  Future<void> _playSound(String type) async {
    try {
      final player = AudioPlayer();
      await player.play(AssetSource("sounds/$type.mp3"));
      // Dispose player when finished to free resources
      player.onPlayerComplete.listen((_) async {
        try {
          await player.stop();
          await player.dispose();
        } catch (_) {}
      });
    } catch (e, st) {
      // show debug info in console so you can see the error
      debugPrint('playSound error for "$type": $e');
      debugPrint('$st');
    }
  }

  // background music (persistent)
  Future<void> _playBackgroundMusic() async {
    try {
      await _bgMusic.setReleaseMode(ReleaseMode.loop);
      await _bgMusic.play(AssetSource("sounds/bg.mp3"));
      await _bgMusic.setVolume(0.35);
    } catch (e) {
      debugPrint('bg music error: $e');
    }
  }
  // --- end sound helpers ---

  Future<void> _onCardTap(CardModel card) async {
    if (_busy || card.isFaceUp || card.isMatched) return;
    _startTimer();
    _playSound("flip");

    setState(() => card.isFaceUp = true);

    if (_firstSelected == null) {
      _firstSelected = card;
    } else {
      _secondSelected = card;
      _busy = true;
      _moves++;
      await Future.delayed(const Duration(milliseconds: 700));

      if (_firstSelected!.id == _secondSelected!.id) {
        _playSound("match");
        _firstSelected!.isMatched = true;
        _secondSelected!.isMatched = true;
      } else {
        _firstSelected!.isFaceUp = false;
        _secondSelected!.isFaceUp = false;
      }

      _firstSelected = null;
      _secondSelected = null;
      _busy = false;
      _checkForWin();
    }
  }

  Future<void> _useHint() async {
    if (_hintUsed) return;
    setState(() {
      for (var c in _cards) {
        c.isFaceUp = true;
      }
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      for (var c in _cards) {
        if (!c.isMatched) c.isFaceUp = false;
      }
      _hintUsed = true;
    });
  }

  Future<void> _checkForWin() async {
    if (_cards.every((c) => c.isMatched)) {
      _timer?.cancel();
      _playSound("win");
      _confettiController.play();
      await _saveHighScore();

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('🎉 You Won!'),
          content: Text(
            'Time: ${_formatTime(_secondsElapsed)}\nMoves: $_moves',
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _setupGame();
                setState(() {});
              },
              child: const Text("Play Again"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Home"),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _saveHighScore() async {
    final key = "${widget.difficulty.name}_best";
    final best = _prefs.getInt(key) ?? 9999;
    if (_secondsElapsed < best) {
      await _prefs.setInt(key, _secondsElapsed);
    }
  }

  String _formatTime(int s) {
    final m = s ~/ 60;
    final sec = s % 60;
    return "${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final columns = _cards.length <= 12 ? 3 : 4;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: _useHint,
        child: const Icon(Icons.lightbulb, color: Colors.white),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff7b718e), Color(0xFF2ebf91)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
          ),
          Column(
            children: [
              const SizedBox(height: 70),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white),
                    onPressed: () {
                      _timer?.cancel();
                      Navigator.pop(context);
                    },
                  ),
                  const Spacer(),
                  Text(
                    '⏱ ${_formatTime(_secondsElapsed)}   🎯 $_moves moves',
                    style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  // quick test sound button (debug)
                  IconButton(
                    icon: const Icon(Icons.volume_up, color: Colors.white),
                    tooltip: 'Test flip sound',
                    onPressed: () => _playSound('flip'),
                  ),
                ],
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: _cards.length,
                  itemBuilder: (context, i) {
                    final card = _cards[i];
                    return _MemoryCard(card: card, onTap: () => _onCardTap(card));
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MemoryCard extends StatelessWidget {
  final CardModel card;
  final VoidCallback onTap;

  const _MemoryCard({required this.card, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        decoration: BoxDecoration(
          gradient: card.isFaceUp
              ? const LinearGradient(colors: [Colors.white, Colors.purpleAccent])
              : const LinearGradient(colors: [Colors.deepPurple, Colors.indigo]),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(2, 4))
          ],
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: card.isFaceUp
                ? Text(
              card.content,
              key: ValueKey(card.content),
              style: const TextStyle(fontSize: 36),
            )
                : const Icon(Icons.help_outline,
                key: ValueKey('?'), color: Colors.white, size: 36),
          ),
        ),
      ).animate().scaleXY(begin: 0.9, end: 1.0).fadeIn(duration: 400.ms),
    );
  }
}
