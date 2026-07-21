import 'package:flutter/material.dart';
import '../components/glass_card.dart';
import '../utils/app_colors.dart';

class FlashcardWidget extends StatelessWidget {
  final String text;
  final bool showingAnswer;
  final VoidCallback onTap;

  const FlashcardWidget({
    super.key,
    required this.text,
    required this.showingAnswer,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      child: SizedBox(
        height: 260,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: animation,
                    child: child,
                  ),
                );
              },
              child: Text(
                text,
                key: ValueKey(text),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  showingAnswer
                      ? Icons.visibility
                      : Icons.touch_app_rounded,
                  color: AppColors.subtitle,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  showingAnswer
                      ? "Tap to view question"
                      : "Tap card to reveal answer",
                  style: const TextStyle(
                    color: AppColors.subtitle,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}