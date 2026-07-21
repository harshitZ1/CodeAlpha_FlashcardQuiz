import 'package:flutter/material.dart';
import '../data/flashcard_data.dart';
import '../widgets/control_buttons.dart';
import '../widgets/flashcard_widget.dart';
import '../utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  bool showAnswer = false;

  void nextCard() {
    if (currentIndex < flashcards.length - 1) {
      setState(() {
        currentIndex++;
        showAnswer = false;
      });
    }
  }

  void previousCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        showAnswer = false;
      });
    }
  }

  void flipCard() {
    setState(() {
      showAnswer = !showAnswer;
    });
  }

 @override
Widget build(BuildContext context) {
  final card = flashcards[currentIndex];

  return Scaffold(
    backgroundColor: AppColors.background,
    body: Stack(
      children: [
        // Purple Glow
        Positioned(
          top: -120,
          left: -80,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.purpleGlow.withOpacity(.35),
                  blurRadius: 140,
                  spreadRadius: 50,
                ),
              ],
            ),
          ),
        ),

        // Blue Glow
        Positioned(
          bottom: -120,
          right: -80,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.blueGlow.withOpacity(.30),
                  blurRadius: 140,
                  spreadRadius: 50,
                ),
              ],
            ),
          ),
        ),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                const SizedBox(height: 10),

                const Text(
                  "Flashcard Quiz",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Tap the card to reveal the answer",
                  style: TextStyle(
                    color: AppColors.subtitle,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 20),

                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: (currentIndex + 1) / flashcards.length,
                    minHeight: 8,
                    backgroundColor: AppColors.progressBackground,
                    valueColor: const AlwaysStoppedAnimation(
                      AppColors.primary,
                    ),
                  ),
                ),

                const Spacer(),

                FlashcardWidget(
                  text: showAnswer ? card.answer : card.question,
                  showingAnswer: showAnswer,
                  onTap: flipCard,
                ),

                const Spacer(),

                ControlButtons(
                  onPrevious: previousCard,
                  onNext: nextCard,
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
}