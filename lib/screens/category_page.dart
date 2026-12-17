import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:uas_mobile_lanjut/core/constants/app_constants.dart';
import 'package:uas_mobile_lanjut/data/models/category_model.dart';
import 'package:uas_mobile_lanjut/theme/app_colors.dart';
import 'package:uas_mobile_lanjut/theme/app_sizes.dart';
import 'package:uas_mobile_lanjut/viewmodels/category_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/screens/add_category.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  final CategoryViewmodel _viewModel = CategoryViewmodel();

  @override
  void initState() {
    super.initState();
    _viewModel.getAllCategories();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _openFormCategory([CategoryModel? category]) async {
   final updated = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => AddCategoryPage(categoryData: category,)
    )
   ); 

   if( updated == true ){
    _viewModel.getAllCategories();
   }
  }

  Future<void> _confirmDeleteCategory(CategoryModel category) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Hapus Kategori'),
        content: Text('Apakah anda yakin ingin menghapus kategori "${category.name}" ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text('Hapus'),
          ),
        ],
      ),
    );

    if(confirm != true) return;

    final isSuccess = await _viewModel.deleteCategory(id:category.id);
    if(!mounted)return;

    if(isSuccess){
      await StatusDialog.showSuccess(
        context,
        title: 'Berhasil',
        message: 'Kategori berhasil dihapus!',
        buttonText: 'Oke'
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Gagal',
        message: _viewModel.errorMessage ?? 'Gagal menghapus kategori',
        buttonText: 'Oke'
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: ListenableBuilder(listenable: _viewModel, builder: (context, _) {
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  HighlightText(text: 'Daftar Kategori'),
                ],
              ),
              
              SizedBox(height: 30,),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  PrimaryButton(
                    text: '+ Tambah Kategori',
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    textColor: Colors.white,
                    onPressed: _openFormCategory,
                  )
                ],
              ),

              SizedBox(height: 20,),
              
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
                      'Daftar Kategori (${_viewModel.categories.length})',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryTeks,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Kelola, tambah, edit, atau hapus kategori produk',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: 15,),
              
              Expanded(
                child: _buildCategoryContent()
              ),

            ],
          );
        }),
      ),  
    );
  }

  Widget _buildCategoryContent() {
      switch (_viewModel.categoryState) {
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
              
              Text(_viewModel.errorMessage ?? 'Gagal memuat kategori'),
              
              const SizedBox(height: AppSizes.md),
              
              PrimaryButton(
                text: 'Coba Lagi',
                onPressed: () => _viewModel.getAllCategories(),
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
              const Text('Kategori belum tersedia'),
            ],
          ),
        );

        case ViewState.success:
          return RefreshIndicator(
            onRefresh: _viewModel.getAllCategories,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: _viewModel.categories.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = _viewModel.categories[index];
              return _CardCategory(
                viewmodel: _viewModel,
                category: item,
                onTap: () {},
                onEdit: () => _viewModel.isActionLoading ? null : _openFormCategory(item),
                onDelete: () => _viewModel.isActionLoading ? null : _confirmDeleteCategory(item),
              );
            },
          )
        );
    }
  }
}

class _CardCategory extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback onTap;
  final CategoryViewmodel viewmodel;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _CardCategory({
    required this.category,
    required this.onTap,
    required this.viewmodel,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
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
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(7),
              child: Icon(Icons.category_outlined),
              decoration: BoxDecoration(
                color: AppColors.baseKuning.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold,),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    textAlign: TextAlign.center,
                  ),  
                  Text(
                    category.description,
                    style: Theme.of(context).textTheme.labelSmall,
                  )
                ],
              ),
            ),
            SizedBox(width: 10),
            Row(
              children: [
                PrimaryButton(
                  icon: Icon(
                    Icons.edit,
                    size: 15,
                    color: Colors.white,
                  ),
                  borderRadius: 15,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  textColor: Theme.of(context).colorScheme.onPrimary, 
                  onPressed: onEdit,
                ),
                SizedBox(width: 5,),

                PrimaryButton(
                  icon: Icon(
                    Icons.delete,
                    size: 15,
                    color: Colors.white,
                  ),
                  borderRadius: 15,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                  backgroundColor: Theme.of(context).colorScheme.error,
                  textColor: Theme.of(context).colorScheme.onError,
                  onPressed: onDelete,
                )
              ],
            )
          ]
        ),
      ),
    );
  }
}