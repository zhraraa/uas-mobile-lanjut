import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/cart_model.dart';
import 'package:uas_mobile_lanjut/theme/app_colors.dart';
import 'package:uas_mobile_lanjut/viewmodels/cart_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/cart_item_card.dart';
import 'package:uas_mobile_lanjut/widgets/cart_summary_card.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';

class CartPage extends StatefulWidget {
  final bool showBackButton;
  final int refreshTrigger;

  const CartPage({
    super.key,
    this.showBackButton = false,
    this.refreshTrigger = 0,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartViewmodel _viewModel = CartViewmodel();

  @override
  void initState() {
    super.initState();
    _viewModel.fetchCart();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CartPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (widget.refreshTrigger != oldWidget.refreshTrigger) {
      _viewModel.fetchCart();
    }
  }

  Future<void> _onUpdateQty(int itemId, int newQty) async {
    final isSuccess = await _viewModel.updateItemQuantity(
      itemId: itemId,
      quantity: newQty,
    );

    if (!mounted) return;
    if (!isSuccess) {
      await StatusDialog.showError(
        context,
        title: 'Gagal Memperbarui',
        message: _viewModel.errorMessage ?? 'Gagal mengubah jumlah produk.',
        buttonText: 'Oke',
      );
    }
  }

  Future<void> _onRemoveItem(int itemId) async {
    final isSuccess = await _viewModel.removeItem(itemId);

    if (!mounted) return;
    if (!isSuccess) {
      await StatusDialog.showError(
        context,
        title: 'Gagal Menghapus',
        message: _viewModel.errorMessage ?? 'Gagal menghapus item keranjang.',
        buttonText: 'Oke',
      );
    }
  }

  Future<void> _onClearCartPressed() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.basePutih,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.primaryTeks, width: 2),
        ),
        title: Text(
          'Kosongkan Keranjang?',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.primaryTeks,
          ),
        ),
        content: Text(
          'Semua produk di dalam keranjang akan dihapus.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Batal',
              style: TextStyle(color: AppColors.primaryTeks),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.merahError,
              foregroundColor: AppColors.basePutih,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final isSuccess = await _viewModel.clearCart();
    if (!mounted) return;

    if (isSuccess) {
      await StatusDialog.showSuccess(
        context,
        title: 'Berhasil',
        message: _viewModel.message ?? 'Keranjang berhasil dikosongkan.',
        buttonText: 'Oke',
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Gagal',
        message: _viewModel.errorMessage ?? 'Gagal mengosongkan keranjang.',
        buttonText: 'Oke',
      );
    }
  }

  Future<void> _showOrderSimulationDialog(
    int totalItems,
    double totalPrice,
  ) async {
    final value = totalPrice.toStringAsFixed(0);
    final formatted = value.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );

    await StatusDialog.showSuccess(
      context,
      title: 'Simulasi Pesanan Berhasil',
      message:
          'Total $totalItems item senilai Rp $formatted berhasil disimulasikan!',
      buttonText: 'Oke',
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.basePutih,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            final cart = _viewModel.cart;
            final items = cart?.items ?? [];
            final totalItems = cart?.totalItems ?? 0;
            final totalPrice = cart?.totalPrice ?? 0;
            final canClear = items.isNotEmpty && !_viewModel.isMutating;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (widget.showBackButton) ...[
                        _headerCircleButton(
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.pop(context),
                        )
                      ] else ...[
                        const SizedBox(width: 42),
                      ],

                      HighlightText(
                        text: 'Keranjang',
                      ),
                      
                      _headerCircleButton(
                        icon: Icons.delete_outline,
                        iconColor: canClear
                            ? AppColors.primaryTeks
                            : AppColors.mutedStroke,
                        onTap: canClear ? _onClearCartPressed : null,
                      ),
                    ],
                  ),
                ),
                if (_viewModel.isMutating)
                  const LinearProgressIndicator(
                    color: AppColors.primaryBiru,
                    backgroundColor: AppColors.baseAbu,
                    minHeight: 3,
                  ),
                Expanded(child: _buildBody(items, textTheme)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: CartSummaryCard(
                    totalItems: totalItems,
                    totalPrice: totalPrice,
                    onSimulateOrder: _viewModel.isMutating
                        ? null
                        : () => _showOrderSimulationDialog(
                            totalItems,
                            totalPrice,
                          ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(List<CartItemModel> items, TextTheme textTheme) {
    if (_viewModel.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primaryBiru),
      );
    }

    if (_viewModel.state == ViewState.error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _viewModel.errorMessage ?? 'Gagal memuat keranjang',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.merahError,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                text: 'Coba Lagi',
                onPressed: () => _viewModel.fetchCart(),
                backgroundColor: AppColors.primaryBiru,
                textColor: AppColors.basePutih,
              ),
            ],
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Keranjang masih kosong',
              style: textTheme.bodyMedium?.copyWith(
                fontSize: 14,
                color: const Color(0xFF4B5563),
              ),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () => _viewModel.fetchCart(),
              icon: const Icon(Icons.refresh, color: AppColors.primaryBiru),
              label: const Text(
                'Muat Ulang',
                style: TextStyle(color: AppColors.primaryBiru),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _viewModel.fetchCart,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return CartItemCard(
            item: item,
            onIncrement: _viewModel.isMutating
                ? null
                : () => _onUpdateQty(item.id, item.quantity + 1),
            onDecrement: _viewModel.isMutating
                ? null
                : () {
                    if (item.quantity > 1) {
                      _onUpdateQty(item.id, item.quantity - 1);
                    } else {
                      _onRemoveItem(item.id);
                    }
                  },
          );
        },
      ),
    );
  }

  Widget _headerCircleButton({
    required IconData icon,
    Color iconColor = AppColors.primaryTeks,
    VoidCallback? onTap,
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
        child: Icon(icon, color: iconColor, size: 22),
      ),
    );
  }
}
