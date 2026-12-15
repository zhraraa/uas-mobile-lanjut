import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/data/models/cart_model.dart';
import 'package:uas_mobile_lanjut/theme/app_colors.dart';

class CartItemCard extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;

  const CartItemCard({
    super.key,
    required this.item,
    this.onIncrement,
    this.onDecrement,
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
    final imageUrl = item.product.imageUrl;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.basePutih,
        borderRadius: BorderRadius.circular(18),
        border: const Border(
          top: BorderSide(width: 2, color: AppColors.primaryTeks),
          bottom: BorderSide(width: 5, color: AppColors.primaryTeks),
          left: BorderSide(width: 2, color: AppColors.primaryTeks),
          right: BorderSide(width: 5, color: AppColors.primaryTeks),
        ),
      ),
      child: Row(
        children: [
          // Gambar Produk dari API (atau ikon fallback jika image_url null)
          Container(
            width: 56,
            height: 56,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.baseAbu,
              borderRadius: BorderRadius.circular(12),
            ),
            child: (imageUrl != null && imageUrl.isNotEmpty)
                ? Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.shopping_bag_outlined,
                      color: AppColors.primaryTeks,
                      size: 26,
                    ),
                  )
                : const Icon(
                    Icons.shopping_bag_outlined,
                    color: AppColors.primaryTeks,
                    size: 26,
                  ),
          ),
          const SizedBox(width: 14),

          // Nama Produk & Harga dari API
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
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
                  _formatRupiah(item.price),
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

  Widget _qtyButton({required IconData icon, VoidCallback? onTap}) {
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
