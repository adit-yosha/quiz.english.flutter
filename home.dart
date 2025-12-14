import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final Map<String, String> wordOfTheDay = const {
    'word': 'Explore',
    'meaning': 'Menjelajahi',
    'example': 'Let’s explore new places together.'
  };

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width >= 600;

    final horizontalPadding = isTablet ? 40.0 : 20.0;
    final titleFontSize = isTablet ? 36.0 : 30.0;
    final bodyFontSize = isTablet ? 18.0 : 16.0;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: 60,
              horizontal: horizontalPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 🏫 TITLE
                Text(
                  'Belajar Bahasa Inggris Seru!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(duration: 800.ms).scale(),

                const SizedBox(height: 20),

                Icon(
                  Icons.school_rounded,
                  size: isTablet ? 120 : 100,
                  color: Colors.yellow[200],
                ).animate().slideY(begin: -0.2, end: 0),

                const SizedBox(height: 30),

                // 📖 DESCRIPTION
                Text(
                  'Ayo belajar kosakata Bahasa Inggris dengan cara yang menyenangkan! '
                  'Gunakan menu di bawah untuk mulai berpetualang dan asah kemampuanmu setiap hari.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: bodyFontSize,
                  ),
                ).animate().fadeIn(),

                const SizedBox(height: 40),

                // 🌍 WHY LEARN ENGLISH
                SectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionTitle('🌍 Why Learn English?'),
                      const SizedBox(height: 10),
                      sectionText(
                        'English is the most widely spoken language in the world! '
                        'By learning English, you can watch movies, read stories, '
                        'and talk with people from many countries.',
                        bodyFontSize,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 💡 FUN FACT
                SectionCard(
                  backgroundColor: Colors.lightBlue[50],
                  border: Border.all(color: Colors.white, width: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionTitle('💡 Fun Fact!'),
                      const SizedBox(height: 10),
                      sectionText(
                        'The word “Bookkeeper” is the only English word with three '
                        'consecutive double letters!',
                        bodyFontSize,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 📝 WORD OF THE DAY
                SectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionTitle('📝 Word of the Day'),
                      const SizedBox(height: 10),
                      Text(
                        wordOfTheDay['word']!,
                        style: TextStyle(
                          fontSize: isTablet ? 30 : 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        wordOfTheDay['meaning']!,
                        style: TextStyle(
                          fontSize: bodyFontSize,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Example: ${wordOfTheDay['example']}',
                        style: TextStyle(
                          fontSize: bodyFontSize,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 🌟 TIPS
                SectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sectionTitle('🌟 Tips for Learning'),
                      const SizedBox(height: 10),
                      sectionText(
                        '✅ Learn 5 new words every day\n'
                        '✅ Watch cartoons in English\n'
                        '✅ Speak with friends or family\n'
                        '✅ Play English quizzes',
                        bodyFontSize,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // 👇 FOOTER
                Text(
                  'Pilih menu di bawah untuk mulai belajar 👇',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: bodyFontSize,
                  ),
                ).animate().fadeIn(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Helper Widgets
  static Widget sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.blueAccent,
      ),
    );
  }

  static Widget sectionText(String text, double size) {
    return Text(
      text,
      style: TextStyle(
        fontSize: size,
        color: Colors.black87,
      ),
    );
  }
}

// 🧱 Reusable Card Widget
class SectionCard extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final Border? border;

  const SectionCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
        border: border,
      ),
      child: child,
    );
  }
}
