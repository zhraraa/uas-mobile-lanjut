import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/theme/app_colors.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';

class CartSummaryCard extends StatelessWidget {
  final int totalItems;
  final double totalPrice;
  final VoidCallback? onSimulateOrder;

  const CartSummaryCard({
    super.key,
    required this.totalItems,
    required this.totalPrice,
    this.onSimulateOrder,
  });

  String _formatRupiah(double amount) {
    final value = amount.toStringAsFixed(0);
    final formatted = value.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );
    return 'Rp $formatted';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.basePutih,
        borderRadius: BorderRadius.circular(20),
        border: const Border(
          top: BorderSide(width: 2, color: Colors.black),
          bottom: BorderSide(width: 5, color: Colors.black),
          left: BorderSide(width: 2, color: Colors.black),
          right: BorderSide(width: 5, color: Colors.black),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Item: $totalItems barang',
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryTeks,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Subtotal: ${_formatRupiah(totalPrice)}',
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              PrimaryButton(
                text: 'Simulasi\nPesanan',
                onPressed: totalItems > 0 ? onSimulateOrder : null,
                backgroundColor: AppColors.secondaryBiru,
                textColor: colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                textStyle: textTheme.labelLarge?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  height: 1.15,
                  letterSpacing: 0.2,
                  color: colorScheme.onPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(
            color: AppColors.mutedStroke.withValues(alpha: 0.4),
            thickness: 1,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Total Estimasi:',
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryTeks,
                  ),
                ),
              ),
              HighlightText(
                text: _formatRupiah(totalPrice),
                highlightHeight: 10,
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  color: AppColors.primaryTeks,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
