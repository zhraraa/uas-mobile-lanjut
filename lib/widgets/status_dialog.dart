import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../core/constants/app_constants.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_sizes.dart';
import 'highlight_text.dart';
import 'primary_button.dart';

class StatusDialog extends StatelessWidget {
  final String lottieAsset;
  final String title;
  final String message;
  final String buttonText;
  final Color buttonColor;
  final VoidCallback? onConfirm;

  const StatusDialog({
    super.key,
    required this.lottieAsset,
    required this.title,
    required this.message,
    required this.buttonText,
    required this.buttonColor,
    this.onConfirm,
  });

  static Future<void> showSuccess(
    BuildContext context, {
    String title = 'Berhasil!',
    required String message,
    String buttonText = 'Oke, Siap!',
    VoidCallback? onConfirm,
    bool barrierDismissible = false,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => StatusDialog(
        lottieAsset: AppConstants.lottieSuccess,
        title: title,
        message: message,
        buttonText: buttonText,
        buttonColor: AppColors.primaryBiru,
        onConfirm: onConfirm,
      ),
    );
  }

  static Future<void> showError(
    BuildContext context, {
    String title = 'Gagal!',
    required String message,
    String buttonText = 'Tutup',
    bool isNoInternet = false,
    VoidCallback? onConfirm,
    bool barrierDismissible = true,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => StatusDialog(
        lottieAsset: isNoInternet
            ? AppConstants.lottieNoInternet
            : AppConstants.lottieError,
        title: title,
        message: message,
        buttonText: buttonText,
        buttonColor: AppColors.merahError,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 54),
      child: Container(
        padding: const EdgeInsets.all(AppSizes.xl),
        decoration: BoxDecoration(
          color: AppColors.basePutih,
          borderRadius: AppRadius.borderXl,
          border: Border.all(
            color: AppColors.primaryTeks,
            width: 2.5,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.primaryTeks,
              offset: Offset(5, 6),
              blurRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: AppSizes.lottieSm,
              height: AppSizes.lottieSm,
              child: Transform.scale(
                scale: lottieAsset == AppConstants.lottieSuccess ? 1.3 : 2.2,
                child: Lottie.asset(
                  lottieAsset,
                  fit: BoxFit.contain,
                  animate: true,
                  repeat: false,
                ),
              ),
            ),

            const SizedBox(height: AppSizes.sm),

            HighlightText(
              text: title,
              style: textTheme.headlineMedium?.copyWith(fontSize: 20),
              highlightHeight: 10,
            ),

            const SizedBox(height: AppSizes.md),

            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: AppSizes.lg),

            PrimaryButton(
              text: buttonText,
              isFullWidth: true,
              backgroundColor: buttonColor,
              textColor: AppColors.basePutih,
              padding: const EdgeInsets.symmetric(vertical: 14),
              onPressed: () {
                Navigator.of(context).pop();
                onConfirm?.call();
              },
            ),
          ],
        ),
      ),
    );
  }
}