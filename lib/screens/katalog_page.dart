import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:uas_mobile_lanjut/core/constants/app_constants.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';
import 'package:uas_mobile_lanjut/theme/app_sizes.dart';
import 'package:uas_mobile_lanjut/viewmodels/katalog_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final KatalogViewmodel _viewModel = KatalogViewmodel();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _viewModel.getAllCategories();
    _viewModel.getAllProducts();
    _scrollController.addListener(() {
      final pos = _scrollController.position;
      if (pos.pixels > 0 && pos.pixels >= pos.maxScrollExtent - 200 ) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: ListenableBuilder(listenable: _viewModel, builder: (context, _) {
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 42),
                  HighlightText(text: 'Katalog'),
                  PrimaryButton(
                    icon: Icons.shopping_cart,
                    padding: EdgeInsets.all(5),
                  ),
                ],
              ),
              
              SizedBox(height: 15,),

              _SearchBar(viewmodel: _viewModel),
              
              SizedBox(height: 15,),
              
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      _ChipCategory(
                        label: 'Semua',
                        isSelected: _viewModel.selectedCategoryId == null,
                        onTap: () {
                          _viewModel.selectedCategoryId = null;
                          _viewModel.getAllProducts();
                          if (_scrollController.hasClients) _scrollController.jumpTo(0);
                        }
                      ),
                      
                      const SizedBox(width: 10),
                      
                      ..._viewModel.categories.map((category) {
                        return Padding(
                          padding: EdgeInsetsGeometry.only(right: 10),
                          child: _ChipCategory(
                            label: category.name,
                            isSelected: _viewModel.selectedCategoryId == category.id,
                            onTap: () {
                              _viewModel.selectedCategoryId = category.id;
                              _viewModel.getAllProducts();
                              if (_scrollController.hasClients) _scrollController.jumpTo(0);
                            },
                          ),
                        );
                      })
                    ],
                  ),
                ),
              ),
              
              Expanded(
                child: _buildProductContent()
              ),

              if (_viewModel.isLoadingNextPage)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Lottie.asset(AppConstants.lottieLoading, height: 48),
                ),
            ],
          );
        }),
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
        return GridView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.65,
          ),
          itemCount: _viewModel.products.length,
          itemBuilder: (context, index) {
            final item = _viewModel.products[index];
            return _CardProduct(
              viewmodel: _viewModel,
              product: item,
              onTap: (){

              },
              
              onAddCart: (){

              }
            );
          },
        );
    }
  }
}



class _SearchBar extends StatelessWidget {  
  final KatalogViewmodel viewmodel;

  const _SearchBar({required this.viewmodel});

  @override
  Widget build (BuildContext context){
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(width: 2, color: Colors.black), 
        boxShadow: const [
          BoxShadow(
            color: Colors.black,
            offset: Offset(3, 3),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Cari produk...',
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12),
        ),
        onSubmitted: (value) {
          viewmodel.searchProducts(value);
        },
      ),
    );

  }
}

class _ChipCategory extends StatelessWidget{
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ChipCategory({
    required this.label,
    required this.isSelected,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    final selectedColor = Theme.of(context).colorScheme.secondary;
    final selectedBorder = Colors.black;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: selectedBorder, width: 2),
          boxShadow: isSelected ? [BoxShadow(color: selectedBorder, offset: Offset(0, 3)),] : []
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : selectedBorder,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _CardProduct extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback onAddCart;
  final KatalogViewmodel viewmodel;

  const _CardProduct({
    required this.product,
    required this.onTap,
    required this.onAddCart,
    required this.viewmodel
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: product.imageUrl != null && product.imageUrl!.isNotEmpty
                    ? Image.network(
                      product.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => 
                        Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.grey,
                          size: 32,  
                        ),
                    )
                    : const Icon(Icons.inventory_2_outlined,
                          color: Colors.grey, size: 32), 
                ),
              ) 
            ),
            const SizedBox(height: 10),
            Text(
              product.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium
            ),
            const SizedBox(height: 4),

            Text(
              viewmodel.formatPrice(product.price),
              style: Theme.of(context).textTheme.labelLarge
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  product.stock > 0 ? 'Stok: ${product.stock}' : 'Stok Habis',
                  style: TextStyle(
                    color: product.stock > 0 ? Colors.grey[700] : Colors.red,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                GestureDetector(
                  onTap: product.stock > 0 ? onAddCart : null,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: product.stock > 0 ? primaryColor : Colors.grey[400],
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black, width: 1.5),
                      boxShadow: const [
                        BoxShadow(color: Colors.black, offset: Offset(1.5, 1.5)),
                      ],
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}