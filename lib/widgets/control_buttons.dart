import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

class ControlButtons extends StatelessWidget {
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const ControlButtons({
    super.key,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: CustomButton(
            text: "Previous",
            icon: Icons.arrow_back_ios_new_rounded,
            onPressed: onPrevious,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: CustomButton(
            text: "Next",
            icon: Icons.arrow_forward_ios_rounded,
            onPressed: onNext,
          ),
        ),
      ],
    );
  }
}