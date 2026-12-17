import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:uas_mobile_lanjut/core/constants/app_constants.dart';
import 'package:uas_mobile_lanjut/core/constants/app_route.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/theme/app_sizes.dart';
import 'package:uas_mobile_lanjut/viewmodels/detail_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/product_image.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';

class DetailPage extends StatefulWidget {
  final int productId;
  const DetailPage({super.key, required this.productId});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final DetailViewmodel _viewModel = DetailViewmodel();

  @override
  void initState() {
    super.initState();
    _viewModel.getProductById(widget.productId);
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListenableBuilder(listenable: _viewModel, builder: (context, _) {
          return LayoutBuilder(builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),

                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 24.0, vertical: 18),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      SizedBox(
                        width: double.infinity,

                        child: Stack(
                          alignment: Alignment.center,

                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                            
                              child: PrimaryButton(
                                icon: Icons.arrow_back,
                                padding: EdgeInsets.all(6.0),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ),

                            HighlightText(
                              text: 'Detail',
                            ),

                            Align(
                              alignment: Alignment.centerRight,
                              
                              child: Row(
                                mainAxisSize: MainAxisSize.min,

                                children: [
                                  PrimaryButton(
                                    icon: Icons.favorite_outline,
                                    padding: EdgeInsets.all(6.0),
                                    onPressed: () {},
                                  ),
                                
                                  SizedBox(width: 6),

                                  PrimaryButton(
                                    icon: Icons.share,
                                    padding: EdgeInsets.all(6.0),
                                    onPressed: () {},
                                  )
                                ],
                              )
                            ),
                          ],
                        ), 
                      ),

                      SizedBox(height: 16.0),

                      if (_viewModel.state == ViewState.loading || _viewModel.state == ViewState.initial)
                        SizedBox(
                          height: constraints.maxHeight - 120,
                          child: Center(
                            child: Lottie.asset(
                              AppConstants.lottieLoading,
                              width: AppSizes.lottieMd,
                              height: AppSizes.lottieMd,
                            ),
                          )
                        )
                      else if (_viewModel.state == ViewState.error)
                        SizedBox(
                          height: constraints.maxHeight - 120,
                          child: Center(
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
                                  onPressed: () => _viewModel.getProductById(widget.productId),
                                ),
                              ],
                            ),
                          )
                        )
                      else if (_viewModel.state == ViewState.empty)
                        SizedBox(
                          height: constraints.maxHeight - 120,
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Lottie.asset(AppConstants.lottieEmpty, width: AppSizes.lottieMd),
                                const SizedBox(height: AppSizes.sm),
                                const Text('Produk belum tersedia'),
                              ],
                            ),
                          )
                        )
                      else if (_viewModel.state == ViewState.success) ... [
                        Container(
                          height: 270,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.0),
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            border: Border.all(
                              color: Theme.of(context).colorScheme.onSurface,
                              width: 2.0,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).colorScheme.onSurface,
                                offset: const Offset(3, 5),
                              ),
                            ],
                          ),

                          child: ProductImage(
                            imageUrl: _viewModel.product?.imageUrl,
                            width: double.infinity,
                            height: 270,
                          )
                        ),

                        SizedBox(height: 16.0),

                        Text(
                          _viewModel.product?.name ?? '',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),

                        SizedBox(height: 8.0),

                        Row(
                          children: [
                            Text(
                              'Stok: ${_viewModel.product?.stock}',
                              style: Theme.of(context).textTheme.labelLarge
                            ),

                            SizedBox(
                              width: 16.0,
                              height: 16.0,
                              child: VerticalDivider(
                                color: const Color.fromARGB(58, 0, 0, 0),
                                thickness: 2,
                              ),
                            ),

                            Text(
                              'Berat: ${_viewModel.product?.weight ?? '-'} gr',
                              style: Theme.of(context).textTheme.bodySmall
                            )
                          ],
                        ),

                        SizedBox(height: 16.0),

                        HighlightText(
                          text: _viewModel.product != null ? _viewModel.formatPrice(_viewModel.product!.price) : '-',
                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            fontSize: 20,
                          ),
                          highlightHeight: 10.0,
                        ),

                        SizedBox(height: 16.0),

                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.0),
                            color: Theme.of(context).colorScheme.surface,
                            border: Border.all(
                              color: Theme.of(context).colorScheme.onSurface,
                              width: 2.0,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).colorScheme.onSurface,
                                offset: const Offset(3, 5),
                              ),
                            ],
                          ),
                        
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Deskripsi',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 6),

                              Text(
                                _viewModel.product?.description ?? '',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  height: 1.45,
                                ),
                              )
                            ],
                          )
                        ),

                        const SizedBox(height: 18.0),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Informasi Tambahan',
                                    style: Theme.of(context).textTheme.labelLarge,
                                  ),
                                  const SizedBox(height: 8.0),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.surface,
                                      borderRadius: BorderRadius.circular(12.0),
                                      border: Border.all(
                                        color: Theme.of(context).colorScheme.onSurface,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Kategori: ${_viewModel.product?.category?.name ?? '-'}', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)),
                                        SizedBox(height: 2),
                                        Text('SKU: ${_viewModel.product?.sku}', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)),
                                        SizedBox(height: 2),
                                        Text('Slug: ${_viewModel.product?.slug}', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 14.0),

                            Column(
                              children: [
                                Text('QTY', style: Theme.of(context).textTheme.labelLarge),
                                SizedBox(height: 10.0),
                                Row(
                                  children: [
                                    PrimaryButton(
                                      icon: Icons.remove,
                                      width: 38,
                                      height: 38,
                                      padding: EdgeInsets.zero,
                                      onPressed: () {
                                        _viewModel.decreaseQty();
                                      },
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                      child: Text(_viewModel.qty.toString(), style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 16)),
                                    ),
                                    PrimaryButton(
                                      icon: Icons.add,
                                      width: 38,
                                      height: 38,
                                      padding: EdgeInsets.zero,
                                      onPressed: () {
                                        _viewModel.increaseQty();
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 24.0),

                        PrimaryButton(
                          text: 'Tambah Keranjang',
                          icon: Icons.shopping_cart_outlined,
                          isFullWidth: true,
                          backgroundColor: Theme.of(context).colorScheme.tertiary,
                          textColor: Theme.of(context).colorScheme.onTertiary,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                          isLoading: _viewModel.isAddToCartLoading,
                          onPressed: (!_viewModel.isAddToCartLoading) ? () async {
                            final success = await _viewModel.addToCart();

                            if (!context.mounted) return;
                            
                            if (success) {
                              await StatusDialog.showSuccess(
                                context,
                                title: 'Berhasil',
                                message: _viewModel.addToCartMessage ?? 'Produk berhasil ditambahkan ke keranjang.',
                                buttonText: 'Ke Keranjang',
                                onConfirm: () {
                                  Navigator.pushReplacementNamed(context, AppRoutes.cart);
                                },
                              );
                            } else {
                              await StatusDialog.showError(
                                context,
                                title: 'Gagal',
                                message: _viewModel.errorMessage ?? 'Terjadi kesalahan saat menambahkan ke keranjang.',
                              );
                            }
                          } : null
                        ),
                      ]
                    ],
                  ),
                ),
              ),
            );
          });
        }),
      ),
    );
  }
}