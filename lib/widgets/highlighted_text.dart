import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class HighlightedText extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const HighlightedText({super.key, required this.text, this.style});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: -3,
          right: -3,
          bottom: 1,
          child: Container(
            height: 9,
            decoration: BoxDecoration(
              color: AppColors.baseKuning,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        Text(text, style: style),
      ],
    );
  }
}
