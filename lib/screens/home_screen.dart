import 'package:flutter/material.dart';
import '../data/flashcard_data.dart';
import '../widgets/control_buttons.dart';
import '../widgets/flashcard_widget.dart';
import '../utils/app_colors.dart';
import 'add_flashcard_screen.dart';
import '../models/flashcard.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  bool showAnswer = false;
  
  Future<void> saveFlashcards() async {
 final prefs = await SharedPreferences.getInstance();

  final data = flashcards
      .map((card) => jsonEncode(card.toJson()))
      .toList();

  await prefs.setStringList('flashcards', data);
}

Future<void> loadFlashcards() async {
  final prefs = await SharedPreferences.getInstance();

  final data = prefs.getStringList('flashcards');

  if (data != null && data.isNotEmpty) {
    flashcards = data
        .map((item) => Flashcard.fromJson(jsonDecode(item)))
        .toList();

    setState(() {});
  }
}

@override
void initState() {
  super.initState();
  loadFlashcards();
}
  
  void editCurrentFlashcard() {
  final questionController = TextEditingController(
    text: flashcards[currentIndex].question,
  );

  final answerController = TextEditingController(
    text: flashcards[currentIndex].answer,
  );

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Edit Flashcard"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: questionController,
                decoration: const InputDecoration(
                  labelText: "Question",
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: answerController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Answer",
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(context);

              showDialog(
                context: this.context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("Delete Flashcard"),
                    content: const Text(
                      "Are you sure you want to delete this flashcard?",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Cancel"),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () async {
                          setState(() {
                            if (flashcards.length > 1) {
                              flashcards.removeAt(currentIndex);

                              if (currentIndex >= flashcards.length) {
                                currentIndex = flashcards.length - 1;
                              }

                              showAnswer = false;
                            }
                          });
                        await saveFlashcards();
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Delete",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),

          ElevatedButton(
           onPressed: () async {
              setState(() {
                flashcards[currentIndex] = Flashcard(
                  question: questionController.text.trim(),
                  answer: answerController.text.trim(),
                );
              });
            await saveFlashcards();
              Navigator.pop(context);
            },
            child: const Text("Save"),
            
          ),
        ],
      );
    },
  );
}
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
  Future<void> openAddScreen() async {
  final result = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const AddFlashcardScreen(),
    ),
  );

  if (result == true) {
    setState(() {
      currentIndex = flashcards.length - 1;
      showAnswer = false;
    });
  }
await saveFlashcards();
  }


 @override
Widget build(BuildContext context) {
  final card = flashcards[currentIndex];

 return Scaffold(
  backgroundColor: AppColors.background,

  floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

  floatingActionButton: Padding(
    padding: const EdgeInsets.only(
      bottom: 70,
      right: 5,
    ),
    child: FloatingActionButton(
      backgroundColor: AppColors.primary,
      onPressed: openAddScreen,
      child: const Icon(
        Icons.add,
        color: Colors.white,
      ),
    ),
  ),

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
                  color: AppColors.purpleGlow.withValues(alpha: .35),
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
                  color: AppColors.blueGlow.withValues(alpha: .30),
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
const SizedBox(height: 20),

SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    icon: const Icon(Icons.quiz),
    label: const Text("Start Quiz"),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const QuizScreen(),
        ),
      );
    },
  ),
),

const SizedBox(height: 20),
                const Spacer(),

                FlashcardWidget(
  text: showAnswer ? card.answer : card.question,
  showingAnswer: showAnswer,
  onTap: flipCard,
  onLongPress: editCurrentFlashcard,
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