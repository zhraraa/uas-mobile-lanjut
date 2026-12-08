import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../theme/app_colors.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/cart_summary_card.dart';
import '../widgets/highlight_text.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final List<CartItem> _cartItems = [
    CartItem(
      id: 1,
      title: 'Blue Frock',
      price: 29.99,
      discountPercentage: 11.7125,
      quantity: 4,
      placeholderIcon: Icons.checkroom_outlined,
    ),
    CartItem(
      id: 2,
      title: 'Generic Motorcycle',
      price: 3999.99,
      discountPercentage: 11.7125,
      quantity: 3,
      placeholderIcon: Icons.two_wheeler_outlined,
    ),
    CartItem(
      id: 3,
      title: 'IPhone 6',
      price: 299.99,
      discountPercentage: 11.7125,
      quantity: 3,
      placeholderIcon: Icons.phone_iphone_outlined,
    ),
    CartItem(
      id: 4,
      title: 'Baseball Ball',
      price: 8.99,
      discountPercentage: 11.7125,
      quantity: 2,
      placeholderIcon: Icons.sports_baseball_outlined,
    ),
  ];

  double get _subtotal =>
      _cartItems.fold(0, (sum, item) => sum + item.subtotal);

  double get _totalDiscount =>
      _cartItems.fold(0, (sum, item) => sum + item.discountAmount);

  double get _totalEstimate => _subtotal - _totalDiscount;

  int get _totalQty => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  void _incrementQty(int index) {
    setState(() {
      _cartItems[index].quantity++;
    });
  }

  void _decrementQty(int index) {
    setState(() {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        _cartItems.removeAt(index);
      }
    });
  }

  void _clearCart() {
    if (_cartItems.isEmpty) return;
    setState(() {
      _cartItems.clear();
    });
  }

  void _showOrderSimulationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.basePutih,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.primaryTeks, width: 1.8),
        ),
        title: Text(
          'Simulasi Pesanan Berhasil',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 1.3,
            color: AppColors.primaryTeks,
          ),
        ),
        content: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.baseSukses,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'Total $_totalQty item senilai \$${_totalEstimate.toStringAsFixed(2)} berhasil disimulasikan!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              height: 1.5,
              color: AppColors.hijauSukses,
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBiru,
              foregroundColor: AppColors.basePutih,
            ),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.basePutih,
      body: SafeArea(
        child: Column(
          children: [
            // Header: Back, Judul Keranjang (22-24px ExtraBold + Stabilo), Hapus
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _headerCircleButton(
                    icon: Icons.arrow_back,
                    onTap: () => Navigator.maybePop(context),
                  ),
                  HighlightText(
                    text: 'Keranjang',
                    highlightHeight: 10,
                    style: textTheme.headlineMedium?.copyWith(
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      color: AppColors.primaryTeks,
                    ),
                  ),
                  _headerCircleButton(
                    icon: Icons.delete_outline,
                    onTap: _clearCart,
                  ),
                ],
              ),
            ),

            // List Item Keranjang
            Expanded(
              child: _cartItems.isEmpty
                  ? Center(
                      child: Text(
                        'Keranjang masih kosong',
                        style: textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                          color: const Color(0xFF4B5563),
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      itemCount: _cartItems.length,
                      itemBuilder: (context, index) {
                        return CartItemCard(
                          item: _cartItems[index],
                          onIncrement: () => _incrementQty(index),
                          onDecrement: () => _decrementQty(index),
                        );
                      },
                    ),
            ),

            // Ringkasan Keranjang
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: CartSummaryCard(
                subtotal: _subtotal,
                discount: _totalDiscount,
                total: _totalEstimate,
                onSimulateOrder: _showOrderSimulationDialog,
              ),
            ),
          ],
        ),
      ),

      // Bottom Nav (Caption 11-12px SemiBold)
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.basePutih,
          border: Border(
            top: BorderSide(
              color: AppColors.mutedStroke.withValues(alpha: 0.35),
              width: 1,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(icon: Icons.home_outlined, label: 'Beranda'),
            _navItem(icon: Icons.grid_view_outlined, label: 'Katalog'),
            _activeCartNavItem(),
            _navItem(icon: Icons.person_outline, label: 'Profil'),
          ],
        ),
      ),
    );
  }

  Widget _headerCircleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.basePutih,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primaryTeks, width: 1.8),
          boxShadow: const [
            BoxShadow(
              color: AppColors.primaryTeks,
              offset: Offset(0, 2.5),
              blurRadius: 0,
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.primaryTeks, size: 22),
      ),
    );
  }

  Widget _navItem({required IconData icon, required String label}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(0xFF6B7280), size: 22),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: const Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }

  Widget _activeCartNavItem() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.baseKuning,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primaryTeks, width: 1.5),
              ),
              child: const Icon(
                Icons.shopping_cart_outlined,
                color: AppColors.primaryTeks,
                size: 18,
              ),
            ),
            if (_totalQty > 0)
              Positioned(
                right: -5,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBiru,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$_totalQty',
                    style: const TextStyle(
                      color: AppColors.basePutih,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          'Keranjang',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: AppColors.primaryTeks,
          ),
        ),
      ],
    );
  }
}
