import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Halaman Kuis (kode dari sebelumnya, dipisah ke file terpisah atau class baru)
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final List<Map<String, String>> vocabulary = [
    {'english': 'Apple', 'indonesian': 'Apel'},
    {'english': 'Book', 'indonesian': 'Buku'},
    {'english': 'Cat', 'indonesian': 'Kucing'},
    {'english': 'Dog', 'indonesian': 'Anjing'},
    {'english': 'Sun', 'indonesian': 'Matahari'},
  ];

  int currentQuestionIndex = 0;
  int score = 0;
  String? selectedAnswer;
  bool? isCorrect;

  void checkAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      isCorrect = answer == vocabulary[currentQuestionIndex]['indonesian'];
      if (isCorrect!) {
        score += 10;
      }
    });

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        selectedAnswer = null;
        isCorrect = null;
        if (currentQuestionIndex < vocabulary.length - 1) {
          currentQuestionIndex++;
        } else {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Selamat!'),
              content: Text('Kuis selesai! Skor kamu: $score'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      currentQuestionIndex = 0;
                      score = 0;
                    });
                  },
                  child: const Text('Main Lagi'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context); // Kembali ke landing page
                  },
                  child: const Text('Kembali ke Beranda'),
                ),
              ],
            ),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentVocab = vocabulary[currentQuestionIndex];
    final List<String> options = [
      currentVocab['indonesian']!,
      'Bola',
      'Meja',
      'Pohon',
    ]..shuffle();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: const Text(
          'Kuis Bahasa Inggris',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Skor: $score',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.blue,
                  ),
            ).animate().fadeIn(duration: 500.ms),
            const SizedBox(height: 20),
            Text(
              'Apa arti dari "${currentVocab['english']}"?',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ).animate().scale(duration: 600.ms),
            const SizedBox(height: 20),
            if (selectedAnswer != null)
              Text(
                isCorrect! ? 'Benar!' : 'Salah, coba lagi!',
                style: TextStyle(
                  color: isCorrect! ? Colors.green : Colors.red,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().shake(duration: 300.ms),
            const SizedBox(height: 20),
            ...options.map((option) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ElevatedButton(
                    onPressed: selectedAnswer == null
                        ? () => checkAnswer(option)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedAnswer == option
                          ? (isCorrect! ? Colors.green : Colors.red)
                          : Colors.blue[100],
                      padding: const EdgeInsets.all(16),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: Text(
                      option,
                      style: const TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  ),
                ).animate().slideY(begin: 0.2, end: 0, duration: 400.ms)),
          ],
        ),
      ),
    );
  }
}

// Landing Page
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Judul aplikasi
              Text(
                'Belajar Bahasa Inggris Seru!',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(duration: 800.ms).scale(),
              const SizedBox(height: 20),
              // Gambar ikon (gunakan asset atau placeholder)
              Icon(
                Icons.school_rounded,
                size: 100,
                color: Colors.yellow[200],
              ).animate().slideY(begin: -0.2, end: 0, duration: 600.ms),
              const SizedBox(height: 30),
              // Tombol Mulai Belajar
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QuizPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Mulai Belajar',
                  style: TextStyle(fontSize: 24, color: Colors.white),
                ),
              ).animate().slideX(begin: 0.2, end: 0, duration: 600.ms),
              const SizedBox(height: 20),
              // Tombol Petunjuk
              OutlinedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Petunjuk'),
                      content: const Text(
                        'Selamat datang di aplikasi Belajar Bahasa Inggris! '
                        'Tekan "Mulai Belajar" untuk menjawab kuis kosakata. '
                        'Pilih jawaban yang benar untuk mendapatkan poin!',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Mengerti'),
                        ),
                      ],
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Petunjuk',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ).animate().slideX(begin: -0.2, end: 0, duration: 600.ms),
              const SizedBox(height: 20),
              // Tombol Keluar
              TextButton(
                onPressed: () {
                  // Keluar dari aplikasi
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'Keluar',
                  style: TextStyle(fontSize: 18, color: Colors.white70),
                ),
              ).animate().fadeIn(duration: 800.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belajar Bahasa Inggris',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      home: const MyHomePage(title: 'Belajar Bahasa Inggris'),
    );
  }
}

void main() {
  runApp(const MyApp());
}
