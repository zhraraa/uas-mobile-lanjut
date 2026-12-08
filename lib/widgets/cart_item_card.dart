import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../theme/app_colors.dart';

class CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.basePutih,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primaryTeks, width: 1.8),
        boxShadow: const [
          BoxShadow(
            color: AppColors.primaryTeks,
            offset: Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          // Area gambar produk (Soft Cool Gray / baseAbu)
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.baseAbu,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              item.placeholderIcon,
              color: AppColors.primaryTeks,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),

          // Nama Produk (13-14px Bold, maxLines: 2) & Harga (13px Bold)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                    color: AppColors.primaryTeks,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '\$${item.price.toStringAsFixed(2)}',
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    color: AppColors.primaryTeks,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Stepper (-) qty (+)
          Row(
            children: [
              _qtyButton(icon: Icons.remove, onTap: onDecrement),
              SizedBox(
                width: 28,
                child: Text(
                  '${item.quantity}',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryTeks,
                  ),
                ),
              ),
              _qtyButton(icon: Icons.add, onTap: onIncrement),
            ],
          ),
        ],
      ),
    );
  }

  Widget _qtyButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: AppColors.basePutih,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.primaryTeks, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: AppColors.primaryTeks,
              offset: Offset(0, 2),
              blurRadius: 0,
            ),
          ],
        ),
        child: Icon(icon, size: 16, color: AppColors.primaryTeks),
      ),
    );
  }
}
