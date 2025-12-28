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
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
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
        colorSchemeSeed: Colors.deepPurple,
        fontFamily: 'Poppins',
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        fontFamily: 'Poppins',
        brightness: Brightness.dark,
      ),
      home: SplashScreen(onToggleTheme: _toggleTheme),
    );
  }
}

// ✅ 1️⃣ Enhanced Splash Screen
class SplashScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const SplashScreen({super.key, required this.onToggleTheme});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                WelcomeScreen(onToggleTheme: widget.onToggleTheme),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.psychology_rounded,
                  size: 100,
                  color: Colors.white,
                ).animate().scale(duration: 800.ms).shimmer(duration: 1500.ms),
              ),
              const SizedBox(height: 40),
              const Text(
                "Memory Match",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ).animate().fadeIn(duration: 1000.ms).slideY(begin: 0.3, end: 0),
              const SizedBox(height: 8),
              const Text(
                "DELUXE",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 4,
                ),
              ).animate().fadeIn(delay: 500.ms, duration: 1000.ms),
              const SizedBox(height: 60),
              SizedBox(
                width: 200,
                child: LinearProgressIndicator(
                  backgroundColor: Colors.white.withOpacity(0.3),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ✅ 2️⃣ Enhanced Welcome Screen
class WelcomeScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  const WelcomeScreen({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.psychology_rounded,
                      size: 80,
                      color: Colors.white,
                    ),
                  ).animate().scale(duration: 800.ms),
                  const SizedBox(height: 30),
                  const Text(
                    "Welcome to",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Memory Match",
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ).animate().fadeIn(duration: 1000.ms).shimmer(duration: 1500.ms),
                  const Text(
                    "DELUXE",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w300,
                      color: Colors.white70,
                      letterSpacing: 4,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.white, Colors.white70],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HomePage(onToggleTheme: onToggleTheme),
                          ),
                        );
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Let's Start",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF667eea),
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward_rounded,
                              color: Color(0xFF667eea), size: 28),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3, end: 0),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ✅ 3️⃣ Enhanced HomePage (Difficulty Selection)
enum Difficulty { easy, medium, hard }

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const HomePage({super.key, required this.onToggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Difficulty _difficulty = Difficulty.easy;
  late SharedPreferences _prefs;
  Map<String, int> _bestTimes = {};

  @override
  void initState() {
    super.initState();
    _loadBestScores();
  }

  Future<void> _loadBestScores() async {
    _prefs = await SharedPreferences.getInstance();
    setState(() {
      _bestTimes = {
        'easy': _prefs.getInt('easy_best') ?? 0,
        'medium': _prefs.getInt('medium_best') ?? 0,
        'hard': _prefs.getInt('hard_best') ?? 0,
      };
    });
  }

  String _formatTime(int s) {
    if (s == 0) return '--:--';
    final m = s ~/ 60;
    final sec = s % 60;
    return "${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Memory Match',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.settings_rounded, color: Colors.white),
                      onPressed: widget.onToggleTheme,
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.psychology_rounded,
                          size: 60,
                          color: Colors.white,
                        ),
                      ).animate().scale(duration: 600.ms),
                      const SizedBox(height: 30),
                      const Text(
                        'Choose Your Challenge',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),
                      // Difficulty Cards
                      _buildDifficultyCard(
                        difficulty: Difficulty.easy,
                        title: 'Easy',
                        subtitle: '6 Pairs',
                        icon: Icons.sentiment_satisfied_alt,
                        color: const Color(0xFF4ade80),
                      ),
                      const SizedBox(height: 16),
                      _buildDifficultyCard(
                        difficulty: Difficulty.medium,
                        title: 'Medium',
                        subtitle: '8 Pairs',
                        icon: Icons.sentiment_neutral,
                        color: const Color(0xFFfbbf24),
                      ),
                      const SizedBox(height: 16),
                      _buildDifficultyCard(
                        difficulty: Difficulty.hard,
                        title: 'Hard',
                        subtitle: '12 Pairs',
                        icon: Icons.local_fire_department,
                        color: const Color(0xFFef4444),
                      ),
                      const SizedBox(height: 40),
                      // Start Button
                      Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.white, Colors.white70],
                          ),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GamePage(difficulty: _difficulty),
                              ),
                            ).then((_) => _loadBestScores());
                          },
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.play_arrow_rounded,
                                  color: Color(0xFF667eea), size: 32),
                              SizedBox(width: 10),
                              Text(
                                "Start Game",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF667eea),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(duration: 800.ms).scale(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyCard({
    required Difficulty difficulty,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    final isSelected = _difficulty == difficulty;
    final bestTime = _bestTimes[difficulty.name] ?? 0;

    return GestureDetector(
      onTap: () => setState(() => _difficulty = difficulty),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white
              : Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 3,
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ]
              : [],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: isSelected ? Colors.black54 : Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Best Time',
                  style: TextStyle(
                    color: isSelected ? Colors.black54 : Colors.white70,
                    fontSize: 12,
                  ),
                ),
                Text(
                  _formatTime(bestTime),
                  style: TextStyle(
                    color: isSelected ? color : Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0);
  }
}

// ✅ 4️⃣ Enhanced Game Page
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
  bool _paused = false;
  bool _hintUsed = false;
  bool _soundEnabled = true;
  int _moves = 0;
  int _secondsElapsed = 0;
  Timer? _timer;
  final ConfettiController _confettiController =
  ConfettiController(duration: const Duration(seconds: 3));
  final AudioPlayer _bgMusic = AudioPlayer();
  late SharedPreferences _prefs;

  static const List<String> _emojiPool = [
    '🐶', '🐱', '🐻', '🐼', '🦁', '🐸', '🐔', '🦄', '🐝', '🐙',
    '🍎', '🍩', '🚗', '🚀', '🎮', '🎵', '💎', '⚡', '🎲', '❤️'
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
    setState(() {
      _soundEnabled = _prefs.getBool('sound_enabled') ?? true;
    });
  }

  void _toggleSound() {
    setState(() {
      _soundEnabled = !_soundEnabled;
      _prefs.setBool('sound_enabled', _soundEnabled);
      if (_soundEnabled) {
        _playBackgroundMusic();
      } else {
        _bgMusic.pause();
      }
    });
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
        ...[
          CardModel(id: e.hashCode, content: e),
          CardModel(id: e.hashCode, content: e)
        ]
    ]..shuffle();

    _moves = 0;
    _secondsElapsed = 0;
    _hintUsed = false;
    _busy = false;
    _paused = false;
    _firstSelected = null;
    _secondSelected = null;
    _timer?.cancel();
    _running = false;
  }

  void _startTimer() {
    if (_running) return;
    _running = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && !_paused) setState(() => _secondsElapsed++);
    });
  }

  void _togglePause() {
    setState(() {
      _paused = !_paused;
    });
  }

  Future<void> _playSound(String type) async {
    if (!_soundEnabled) return;
    try {
      final player = AudioPlayer();
      // Using web-based short sound effects that are better for games
      String soundUrl;
      switch (type) {
        case 'flip':
        // Short click/tap sound
          soundUrl = 'https://assets.mixkit.co/active_storage/sfx/2568/2568-preview.mp3';
          break;
        case 'match':
        // Success/correct sound
          soundUrl = 'https://assets.mixkit.co/active_storage/sfx/1435/1435-preview.mp3';
          break;
        case 'win':
        // Victory/celebration sound
          soundUrl = 'https://assets.mixkit.co/active_storage/sfx/1435/1435-preview.mp3';
          break;
        default:
          soundUrl = 'https://assets.mixkit.co/active_storage/sfx/2568/2568-preview.mp3';
      }

      await player.play(UrlSource(soundUrl));
      await player.setVolume(0.3);

      player.onPlayerComplete.listen((_) async {
        try {
          await player.stop();
          await player.dispose();
        } catch (_) {}
      });
    } catch (e) {
      debugPrint('playSound error for "$type": $e');
    }
  }

  Future<void> _playBackgroundMusic() async {
    if (!_soundEnabled) return;
    try {
      await _bgMusic.setReleaseMode(ReleaseMode.loop);
      // Relaxing background music for concentration
      await _bgMusic.play(UrlSource('https://assets.mixkit.co/active_storage/sfx/2997/2997-preview.mp3'));
      await _bgMusic.setVolume(0.15);
    } catch (e) {
      debugPrint('bg music error: $e');
    }
  }

  Future<void> _onCardTap(CardModel card) async {
    if (_busy || card.isFaceUp || card.isMatched || _paused) return;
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
    if (_hintUsed || _paused) return;
    _playSound("flip");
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

      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            backgroundColor: Colors.white,
            content: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4ade80).withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.emoji_events,
                      size: 60,
                      color: Color(0xFF4ade80),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '🎉 Congratulations!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  _buildStatRow(Icons.timer, 'Time', _formatTime(_secondsElapsed)),
                  const SizedBox(height: 12),
                  _buildStatRow(Icons.touch_app, 'Moves', '$_moves'),
                  const SizedBox(height: 12),
                  _buildStatRow(Icons.stars, 'Difficulty', widget.difficulty.name.toUpperCase()),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("Home", style: TextStyle(fontSize: 16)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF667eea),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  _setupGame();
                  setState(() {});
                  _playBackgroundMusic();
                },
                child: const Text(
                  "Play Again",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      }
    }
  }

  Widget _buildStatRow(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF667eea)),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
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
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
          ),
          SafeArea(
            child: Column(
              children: [
                // Top Bar
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      // Back Button
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white),
                          onPressed: () {
                            _timer?.cancel();
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      const Spacer(),
                      // Stats Cards
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.timer, color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              _formatTime(_secondsElapsed),
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Container(
                              width: 1,
                              height: 20,
                              color: Colors.white.withOpacity(0.3),
                            ),
                            const SizedBox(width: 16),
                            const Icon(Icons.touch_app, color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              '$_moves',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Sound Toggle
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: Icon(
                            _soundEnabled ? Icons.volume_up : Icons.volume_off,
                            color: Colors.white,
                          ),
                          onPressed: _toggleSound,
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Pause Button
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: Icon(
                            _paused ? Icons.play_arrow : Icons.pause,
                            color: Colors.white,
                          ),
                          onPressed: _togglePause,
                        ),
                      ),
                    ],
                  ),
                ),
                // Game Grid
                Expanded(
                  child: Stack(
                    children: [
                      GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: _cards.length,
                        itemBuilder: (context, i) {
                          final card = _cards[i];
                          return _MemoryCard(
                            card: card,
                            onTap: () => _onCardTap(card),
                            isPaused: _paused,
                          );
                        },
                      ),
                      // Pause Overlay
                      if (_paused)
                        Container(
                          color: Colors.black54,
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.all(40),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.pause_circle_outline,
                                    size: 80,
                                    color: Color(0xFF667eea),
                                  ),
                                  const SizedBox(height: 20),
                                  const Text(
                                    'Game Paused',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF667eea),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 32, vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                    onPressed: _togglePause,
                                    child: const Text(
                                      'Resume',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: !_paused && !_hintUsed
          ? Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFfbbf24), Color(0xFFf59e0b)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFfbbf24).withOpacity(0.5),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 0,
          onPressed: _useHint,
          child: const Icon(Icons.lightbulb, color: Colors.white, size: 28),
        ),
      )
          : null,
    );
  }
}

// ✅ Enhanced Memory Card
class _MemoryCard extends StatelessWidget {
  final CardModel card;
  final VoidCallback onTap;
  final bool isPaused;

  const _MemoryCard({
    required this.card,
    required this.onTap,
    required this.isPaused,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isPaused ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          gradient: card.isFaceUp || card.isMatched
              ? const LinearGradient(
            colors: [Colors.white, Color(0xFFe0e7ff)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
              : LinearGradient(
            colors: [
              const Color(0xFF667eea).withOpacity(0.8),
              const Color(0xFF764ba2).withOpacity(0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: card.isFaceUp ? 15 : 8,
              offset: Offset(0, card.isFaceUp ? 8 : 4),
            ),
          ],
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: child,
              );
            },
            child: card.isFaceUp || card.isMatched
                ? Text(
              card.content,
              key: ValueKey(card.content),
              style: const TextStyle(fontSize: 40),
            )
                : Container(
              key: const ValueKey('back'),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.all(12),
              child: const Center(
                child: Icon(
                  Icons.psychology_rounded,
                  color: Colors.white70,
                  size: 32,
                ),
              ),
            ),
          ),
        ),
      ).animate().fadeIn(duration: 400.ms).scale(begin: const Offset(0.8, 0.8)),
    );
  }}