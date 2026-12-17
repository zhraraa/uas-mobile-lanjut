import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:uas_mobile_lanjut/core/constants/app_constants.dart';
import 'package:uas_mobile_lanjut/core/constants/app_route.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';
import 'package:uas_mobile_lanjut/screens/add_product.dart';
import 'package:uas_mobile_lanjut/theme/app_colors.dart';
import 'package:uas_mobile_lanjut/theme/app_sizes.dart';
import 'package:uas_mobile_lanjut/viewmodels/product_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final ProductViewmodel _viewModel = ProductViewmodel();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _viewModel.getAllProducts();
    _scrollController.addListener(() {
      final pos = _scrollController.position;
      if (pos.pixels > 0 && pos.pixels >= pos.maxScrollExtent - 200) {
        _viewModel.loadNextPage();
      }
    });
  }

  @override
  void dispose() {
    _viewModel.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _openFormProduct([ProductModel? product]) async {
    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => AddProductPage(productData: product),
      ),
    );

    if (updated == true && mounted) {
      _viewModel.getAllProducts();
    }
  }

  Future<void> _confirmDeleteProduct(ProductModel product) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Produk'),
        content: Text('Apakah anda yakin ingin menghapus produk "${product.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    final isSuccess = await _viewModel.deleteProduct(id: product.id);
    if (!mounted) return;

    if (isSuccess) {
      await StatusDialog.showSuccess(
        context,
        title: 'Berhasil',
        message: 'Produk berhasil dihapus!',
        buttonText: 'Oke',
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Gagal',
        message: _viewModel.errorMessage ?? 'Gagal menghapus produk',
        buttonText: 'Oke',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.only(left: 20, right: 20, top: 20),
        child: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    HighlightText(text: 'Daftar Produk'),
                  ],
                ),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    PrimaryButton(
                      text: '+ Tambah Produk',
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      textColor: Colors.white,
                      onPressed: () => _openFormProduct(),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.basePutih,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.primaryTeks, width: 2),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.primaryTeks,
                        offset: Offset(3, 4),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daftar Produk (${_viewModel.products.length})',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryTeks,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Kelola, tambah, edit, atau hapus produk toko',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                Expanded(child: _buildProductContent()),

                if (_viewModel.isLoadingNextPage)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Lottie.asset(AppConstants.lottieLoading, height: 48),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductContent() {
    switch (_viewModel.productState) {
      case ViewState.initial:
      case ViewState.loading:
        return Center(
          child: Lottie.asset(
            AppConstants.lottieLoading,
            width: AppSizes.lottieMd,
            height: AppSizes.lottieMd,
          ),
        );

      case ViewState.error:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: AppSizes.lottieSm,
                height: AppSizes.lottieSm,
                child: Transform.scale(
                  scale: 2.2,
                  child: Lottie.asset(
                    AppConstants.lottieError,
                    fit: BoxFit.contain,
                    animate: true,
                    repeat: false,
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              Text(_viewModel.errorMessage ?? 'Gagal memuat produk'),
              const SizedBox(height: AppSizes.md),
              PrimaryButton(
                text: 'Coba Lagi',
                onPressed: () => _viewModel.getAllProducts(),
              ),
            ],
          ),
        );

      case ViewState.empty:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(AppConstants.lottieEmpty, width: AppSizes.lottieMd),
              const SizedBox(height: AppSizes.sm),
              const Text('Produk belum tersedia'),
            ],
          ),
        );

      case ViewState.success:
        return RefreshIndicator(
          onRefresh: _viewModel.getAllProducts,
          child: ListView.separated(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: _viewModel.products.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = _viewModel.products[index];
              return _CardProduct(
                viewmodel: _viewModel,
                product: item,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.productDetail,
                    arguments: item.id,
                  );
                },
                onEdit: () => _openFormProduct(item),
                onDelete: () => _confirmDeleteProduct(item),
              );
            },
          ),
        );
    }
  }
}

class _CardProduct extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;
  final ProductViewmodel viewmodel;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CardProduct({
    required this.product,
    required this.onTap,
    required this.viewmodel,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = product.imageUrl != null && product.imageUrl!.trim().isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.mutedStroke),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: hasImage
                    ? Image.network(
                        product.imageUrl!,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                        errorBuilder: (_, _, _) => const Icon(
                          Icons.inventory_2_outlined,
                          color: AppColors.mutedStroke,
                          size: 24,
                        ),
                      )
                    : const Icon(
                        Icons.inventory_2_outlined,
                        color: AppColors.mutedStroke,
                        size: 24,
                      ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    viewmodel.formatPrice(product.price),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product.stock > 0 ? 'Stok: ${product.stock}' : 'Stok Habis',
                    style: TextStyle(
                      color: product.stock > 0 ? Colors.grey[700] : Colors.red,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PrimaryButton(
                  icon: const Icon(
                    Icons.edit,
                    size: 15,
                    color: Colors.white,
                  ),
                  borderRadius: 15,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  textColor: Theme.of(context).colorScheme.onPrimary,
                  onPressed: viewmodel.isActionLoading ? null : onEdit,
                ),
                const SizedBox(width: 6),
                PrimaryButton(
                  icon: const Icon(
                    Icons.delete,
                    size: 15,
                    color: Colors.white,
                  ),
                  borderRadius: 15,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  backgroundColor: Theme.of(context).colorScheme.error,
                  textColor: Theme.of(context).colorScheme.onError,
                  onPressed: viewmodel.isActionLoading ? null : onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
