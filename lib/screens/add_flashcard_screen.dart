import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../data/flashcard_data.dart';
import '../utils/app_colors.dart';

class AddFlashcardScreen extends StatefulWidget {
  const AddFlashcardScreen({super.key});

  @override
  State<AddFlashcardScreen> createState() => _AddFlashcardScreenState();
}

class _AddFlashcardScreenState extends State<AddFlashcardScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _questionController =
      TextEditingController();

  final TextEditingController _answerController =
      TextEditingController();

  @override
  void dispose() {
    _questionController.dispose();
    _answerController.dispose();
    super.dispose();
  }

  void saveFlashcard() {
    if (_formKey.currentState!.validate()) {
      flashcards.add(
        Flashcard(
          question: _questionController.text.trim(),
          answer: _answerController.text.trim(),
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Flashcard Added Successfully"),
        ),
      );

      Navigator.pop(context, true);
    }
  }

  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Colors.white54,
      ),
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Add Flashcard"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),

                TextFormField(
                  controller: _questionController,
                  style: const TextStyle(color: Colors.white),
                  decoration: inputDecoration(
                    "Enter Question",
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Question can't be empty";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 25),

                TextFormField(
                  controller: _answerController,
                  style: const TextStyle(color: Colors.white),
                  decoration: inputDecoration(
                    "Enter Answer",
                  ),
                  maxLines: 5,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Answer can't be empty";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: saveFlashcard,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      "Save Flashcard",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}