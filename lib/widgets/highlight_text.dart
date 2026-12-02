import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HighlightText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double highlightHeight;


  const HighlightText({
    super.key,
    required this.text,
    this.style,
    this.highlightHeight = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: -4,
          right: -4,
          bottom: -3,

          child: Container(
            height: highlightHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: Theme.of(context).colorScheme.tertiary,
            ),
          ),
        ),

        Text(
          text,
          style: style ?? Theme.of(context).textTheme.headlineLarge
        )
      ]
    );
  }
}