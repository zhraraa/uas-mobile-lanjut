import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/models/product_model.dart';
import '../models/category_model.dart';
import '../services/category_service.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  List <CategoryModel> categories = [];
  bool isLoadingCategories = true;
  int? selectedCategoryId;

  List<ProductModel> products = [];
  bool isLoadingProducts = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
    loadProducts();
  }

  Future<void> loadCategories()async {
    try{
      final result = await CategoryService().fetchCategories();
      setState(() {
        categories = result;
        isLoadingCategories = false;
      });
    } catch (e) {
      setState(() => isLoadingCategories = false);
      debugPrint('Error load kategori: $e');
    }
  }
  
  Future<void> loadProducts() async {
    setState(() {
      isLoadingProducts = true;
    });

    try{
      final result = await ProductService().fetchProduct(
        categoryId: selectedCategoryId,
      );
      setState(() {
        products = result;
        isLoadingProducts = false;
      });
    } catch (e) {
      setState(() => isLoadingProducts = false);
      debugPrint('Error load data produk: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PrimaryButton(
                  icon: Icons.arrow_back,
                  padding: EdgeInsets.all(5),
                ),
                HighlightText(text: 'Katalog'),
                PrimaryButton(
                  icon: Icons.shopping_cart,
                  padding: EdgeInsets.all(5),
                ),
              ],
            ),
            SizedBox(height: 15,),

            searchBar(),
            SizedBox(height: 15,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: 5),
                child: Row(
                  children: [
                  ChipCategory(
                    label: 'Semua',
                    isSelected: selectedCategoryId == null,
                    onTap: () {
                      setState(() => selectedCategoryId = null);
                      loadProducts();
                    }
                  ),
                  const SizedBox(width: 10),
                  ...categories.map((category) {
                    return Padding(
                      padding: EdgeInsetsGeometry.only(right: 10),
                      child: ChipCategory(
                        label: category.name,
                        isSelected: selectedCategoryId == category.id,
                        onTap: () {
                          setState(() => selectedCategoryId = category.id);
                          loadProducts();
                        },
                      ),
                    );
                  })
                  
                ],
                ),
              ),
            ),
            
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.65,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final item = products[index];
                  return CardProduct(
                    product: item,
                    onTap: (){

                    },
                    onAddCart: (){

                    }
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class searchBar extends StatelessWidget{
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
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Cari produk...',
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );

  }
}

class ChipCategory extends StatelessWidget{
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const ChipCategory({
    super.key,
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

class CardProduct extends StatelessWidget{
  final ProductModel product;
  final VoidCallback onTap;
  final VoidCallback onAddCart;


  const CardProduct({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAddCart
  });

  String formatPrice(String rawPrice) {
    final number = double.tryParse(rawPrice)?.toInt() ?? 0;
    final formatted = number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
    return 'Rp $formatted';
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final secondaryColor = Theme.of(context).colorScheme.secondary;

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

            // 3. HARGA PRODUK
            Text(
              formatPrice(product.price),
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