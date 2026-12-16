import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_sizes.dart';

class ProductImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const ProductImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? AppRadius.borderLg;

    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.basePutih,
        borderRadius: radius,
        border: Border.all(color: AppColors.mutedStroke),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: (imageUrl != null && imageUrl!.trim().isNotEmpty)
            ? Image.network(
                imageUrl!,
                webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                errorBuilder: (_, error, _) {
                  debugPrint('IMAGE ERROR ($imageUrl): $error');
                  return _buildPlaceholder(context);
                },
              )
            : _buildPlaceholder(context),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            color: AppColors.mutedStroke,
            size: AppSizes.iconXl,
          ),
          const SizedBox(height: AppSizes.xs),
          Text(
            'Tanpa Foto',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}