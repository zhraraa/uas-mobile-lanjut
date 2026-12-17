import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String? text;
  final VoidCallback? onPressed;
  final dynamic icon;
  final bool isLoading;
  final bool isFullWidth;
  final double? height;
  final double? width;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsets? padding;
  final double? borderRadius;

  const PrimaryButton({
    super.key,
    this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.height,
    this.width,
    this.textStyle,
    this.backgroundColor,
    this.textColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = isLoading || onPressed == null;
    final bgColor = backgroundColor ?? Theme.of(context).colorScheme.surface;
    final fgColor = textColor ?? Theme.of(context).colorScheme.onSurface;

    return Container(
      width: isFullWidth ? double.infinity : width,
      height: height,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: borderRadius != null ? BorderRadius.circular(borderRadius!) : BorderRadius.circular(999),
        border: Border(
          top: BorderSide(width: 2, color: Colors.black),
          bottom: BorderSide(width: 5, color: Colors.black),
          left: BorderSide(width: 2, color: Colors.black),
          right: BorderSide(width: 5, color: Colors.black),
        ),
      ),

      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isDisabled ? null : onPressed,
          borderRadius: borderRadius != null ? BorderRadius.circular(borderRadius!) : BorderRadius.circular(999),
          
          child: Padding(
            padding: padding!,
            
            child: Center(
              widthFactor: (isFullWidth || width != null) ? null : 1.0,
              heightFactor: height != null ? null : 1.0,
              child: isLoading
                ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: fgColor,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null)
                      if (icon is IconData) ... [
                        Icon(icon, color: fgColor)
                      ] else ... [
                        icon
                      ],
                      
                      if (text != null && icon != null) ...[SizedBox(width: 8)],
                    
                    Text(
                      text ?? '',
                      style: textStyle ?? Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: fgColor,
                      )
                    ),
                  ],
                )
            )
          )
        ),
      ),
    );
  }
}