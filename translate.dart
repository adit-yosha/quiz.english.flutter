import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math';

class TranslatePage extends StatefulWidget {
  const TranslatePage({super.key});

  @override
  State<TranslatePage> createState() => _TranslatePageState();
}

class _TranslatePageState extends State<TranslatePage> {
  final List<Map<String, String>> vocabulary = [
    {'english': 'House', 'indonesian': 'Rumah'},
    {'english': 'Car', 'indonesian': 'Mobil'},
    {'english': 'Water', 'indonesian': 'Air'},
    {'english': 'Chair', 'indonesian': 'Kursi'},
    {'english': 'Tree', 'indonesian': 'Pohon'},
    {'english': 'Bird', 'indonesian': 'Burung'},
    {'english': 'Flower', 'indonesian': 'Bunga'},
    {'english': 'Book', 'indonesian': 'Buku'},
    {'english': 'Sun', 'indonesian': 'Matahari'},
  ];

  int currentQuestionIndex = 0;
  int score = 0;
  bool? isCorrect;
  bool hasRevealedAnswer = false;
  final TextEditingController _controller = TextEditingController();
  final Random _random = Random();

  String _currentHint = '';
  String? _revealedAnswerText;

  @override
  void initState() {
    super.initState();
    _setHintForCurrent();
  }

  void _setHintForCurrent() {
    final correctWord = vocabulary[currentQuestionIndex]['indonesian']!;
    _currentHint = _generateHintStable(correctWord);
    hasRevealedAnswer = false;
    _revealedAnswerText = null;
  }

  /// 🔠 Generate hint stabil per soal (min 2 huruf, maks 4 huruf)
  String _generateHintStable(String word) {
    final cleaned = word;
    final int lettersCount = cleaned.replaceAll(' ', '').length;

    int revealCount = min(4, max(2, (lettersCount / 3).floor()));
    if (revealCount > lettersCount) revealCount = lettersCount;

    final List<int> validIndexes = [];
    for (int i = 0; i < cleaned.length; i++) {
      if (cleaned[i] != ' ') validIndexes.add(i);
    }

    final Set<int> revealed = {};
    while (revealed.length < revealCount &&
        revealed.length < validIndexes.length) {
      final idx = validIndexes[_random.nextInt(validIndexes.length)];
      revealed.add(idx);
    }

    final buffer = StringBuffer();
    for (int i = 0; i < cleaned.length; i++) {
      if (cleaned[i] == ' ') {
        buffer.write(' ');
      } else if (revealed.contains(i)) {
        buffer.write(cleaned[i]);
      } else {
        buffer.write('_');
      }
    }

    return buffer.toString().split('').join(' ');
  }

  void _checkAnswer() {
    final correctAnswer =
        vocabulary[currentQuestionIndex]['indonesian']!.toLowerCase().trim();
    final input = _controller.text.toLowerCase().trim();

    if (input.isEmpty) return;

    setState(() {
      isCorrect = input == correctAnswer;
      if (isCorrect!) score += 10;
    });

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        isCorrect = null;
        _controller.clear();
        _revealedAnswerText = null;

        if (currentQuestionIndex < vocabulary.length - 1) {
          currentQuestionIndex++;
          _setHintForCurrent();
        } else {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Selesai!'),
              content: Text('Kuis Translate selesai!\nSkor kamu: $score'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      currentQuestionIndex = 0;
                      score = 0;
                      _setHintForCurrent();
                    });
                  },
                  child: const Text('Main Lagi'),
                ),
              ],
            ),
          );
        }
      });
    });
  }

  // 🪄 Fungsi untuk menampilkan jawaban & kurangi skor
  void _showAnswer() {
    if (hasRevealedAnswer || score < 5)
      return; // hanya kalau belum pernah & skor cukup

    final correctAnswer = vocabulary[currentQuestionIndex]['indonesian']!;
    setState(() {
      _revealedAnswerText = correctAnswer;
      hasRevealedAnswer = true;
      score = max(0, score - 5);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentVocab = vocabulary[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          'Kuis Translate',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🧮 Skor
              Text(
                'Skor: $score',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(color: Colors.green),
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 30),
              const Text(
                'Terjemahkan kata berikut ke Bahasa Indonesia:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              // 🔤 Kata Inggris
              Text(
                '"${currentVocab['english']}"',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ).animate().scale(duration: 600.ms),

              const SizedBox(height: 25),

              // 🔍 Hint stabil per soal
              Text(
                'Hint: $_currentHint',
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.black54,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(duration: 500.ms),

              const SizedBox(height: 30),

              // ✍️ Input jawaban
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: 'Tulis arti kata di sini...',
                  filled: true,
                  fillColor: Colors.green[50],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20),
                onChanged: (_) => setState(() {}),
              ),

              const SizedBox(height: 20),

              // ✅ Tombol cek jawaban
              ElevatedButton(
                onPressed:
                    _controller.text.trim().isEmpty ? null : _checkAnswer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Cek Jawaban',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),

              const SizedBox(height: 12),

              // 💡 Tombol tampilkan jawaban (−5 poin)
              ElevatedButton.icon(
                onPressed: (hasRevealedAnswer || score < 5)
                    ? null
                    : _showAnswer, // hanya aktif kalau skor ≥ 5 dan belum pernah ditekan
                style: ElevatedButton.styleFrom(
                  backgroundColor: (hasRevealedAnswer || score < 5)
                      ? Colors.grey
                      : Colors.orange,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.lightbulb, color: Colors.white),
                label: Text(
                  score < 5
                      ? 'Butuh minimal 5 poin'
                      : 'Tampilkan Jawaban (-5 poin)',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),

              const SizedBox(height: 20),

              // 🔓 Jawaban muncul setelah ditekan
              if (_revealedAnswerText != null)
                Text(
                  'Jawaban: $_revealedAnswerText',
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 20),

              // Feedback benar/salah
              if (isCorrect != null)
                Text(
                  isCorrect! ? 'Benar!' : 'Salah!',
                  style: TextStyle(
                    color: isCorrect! ? Colors.green : Colors.red,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().shake(duration: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}
