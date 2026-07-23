import 'package:flutter/material.dart';
import '../data/flashcard_data.dart';
import '../models/flashcard.dart';
import '../utils/app_colors.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  bool showAnswer = false;
    int score = 0;
    late List<Flashcard> quizCards;
    void nextQuestion(bool isCorrect) {
  if (isCorrect) {
    score++;
  }

  if (currentQuestion < quizCards.length - 1) {
    setState(() {
      currentQuestion++;
      showAnswer = false;
    });
  } else {
    _showResult();
  }
}

    void _showResult() {

  final percentage = (score / quizCards.length) * 100;
  final wrong = quizCards.length - score;

  String message;

  if (percentage >= 90) {
    message = "🏆 Excellent!";
  } else if (percentage >= 70) {
    message = "👏 Great Job!";
  } else if (percentage >= 50) {
    message = "👍 Good Effort!";
  } else {
    message = "📚 Keep Practicing!";
  }

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("🎉 Quiz Completed"),
      content: Text(
        "✅ Correct : $score\n"
        "❌ Wrong : $wrong\n\n"
        "📊 Score : $score / ${quizCards.length}\n"
        "🎯 Accuracy : ${percentage.toStringAsFixed(1)}%\n\n"
        "$message",
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);

            setState(() {
              currentQuestion = 0;
              score = 0;
              showAnswer = false;
              quizCards.shuffle();
            });
          },
          child: const Text("Play Again"),
        ),
        ElevatedButton(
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

  @override
  void initState() {
  super.initState();

  quizCards = List.from(flashcards);
  quizCards.shuffle();
}
  Widget build(BuildContext context) {
    if (quizCards.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: const Text("Quiz Mode"),
        ),
        body: const Center(
          child: Text(
            "No Flashcards Found",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

Flashcard card = quizCards[currentQuestion];
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("Quiz Mode"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            Text(
              "Question ${currentQuestion + 1} / ${quizCards.length}",
             style: const TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.bold,
  color: Color(0xFF6A1B9A),
),
            ),
            const SizedBox(height: 15),

ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: LinearProgressIndicator(
    value: (currentQuestion + 1) / quizCards.length,
    minHeight: 10,
    backgroundColor: Colors.grey.shade300,
    valueColor: const AlwaysStoppedAnimation(
      Colors.deepPurple,
    ),
  ),
),

            const SizedBox(height: 30),

            Card(
              color: Colors.white,
              elevation: 15,
               shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),
  ),

              child: Padding(
                padding: const EdgeInsets.all(30),

                child: SizedBox(
                  width: double.infinity,
                  height: 250,

                  child: Center(
                    child: Text(
                      showAnswer
                          ? card.answer
                          : card.question,

                      textAlign: TextAlign.center,

                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color : Color(0xFF6A1B9A),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const Spacer(),
  
ElevatedButton.icon(
  onPressed: () {
    setState(() {
      showAnswer = !showAnswer;
    });
  },
  icon: Icon(
    showAnswer ? Icons.visibility_off : Icons.visibility,
  ),
  label: Text(
    showAnswer ? "Hide Answer" : "Show Answer",
  ),
),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.close),
                    label: const Text("Wrong"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      nextQuestion(false);
                    },
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.check),
                    label: const Text("Correct"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      nextQuestion(true);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
    }