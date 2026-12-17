import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';
import 'package:uas_mobile_lanjut/theme/app_colors.dart';
import 'package:uas_mobile_lanjut/viewmodels/product_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/product_image.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';

class AddProductPage extends StatefulWidget {
  final ProductModel? productData;

  const AddProductPage({
    super.key,
    this.productData,
  });

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final ProductViewmodel _viewmodel = ProductViewmodel();
  final ImagePicker _picker = ImagePicker();

  bool get _isEdit => widget.productData != null;

  late TextEditingController _nameController;
  late TextEditingController _skuController;
  late TextEditingController _priceController;
  late TextEditingController _stockController;
  late TextEditingController _weightController;
  late TextEditingController _descriptionController;

  int? _selectedCategoryId;
  bool _isActive = true;
  Uint8List? _selectedImageBytes;
  String? _selectedImageName;

  @override
  void initState() {
    super.initState();
    final product = widget.productData;

    _nameController = TextEditingController(text: product?.name ?? '');
    _skuController = TextEditingController(text: product?.sku ?? '');
    _priceController = TextEditingController(
      text: product != null ? _formatInitialPrice(product.price) : '',
    );
    _stockController = TextEditingController(
      text: product != null ? product.stock.toString() : '',
    );
    _weightController = TextEditingController(
      text: product?.weight?.toString() ?? '',
    );
    _descriptionController = TextEditingController(
      text: product?.description ?? '',
    );

    _selectedCategoryId = product?.category?.id;
    _isActive = product?.isActive ?? true;
    _viewmodel.getAllCategories();
  }

  String _formatInitialPrice(String rawPrice) {
    final parsed = double.tryParse(rawPrice);
    if (parsed == null) return rawPrice;
    if (parsed == parsed.truncateToDouble()) {
      return parsed.toInt().toString();
    }
    return rawPrice;
  }

  @override
  void dispose() {
    _viewmodel.dispose();
    _nameController.dispose();
    _skuController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _weightController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (picked == null) return;

    final Uint8List bytes = await picked.readAsBytes();
    if (!mounted) return;

    if (bytes.length > 2 * 1024 * 1024) {
      await StatusDialog.showError(
        context,
        title: 'Ukuran Terlalu Besar',
        message: 'Ukuran gambar produk maksimal 2 MB.',
        buttonText: 'Oke',
      );
      return;
    }

    setState(() {
      _selectedImageBytes = bytes;
      _selectedImageName = picked.name.isNotEmpty ? picked.name : 'product.jpg';
    });
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    final price = double.parse(_priceController.text.trim().replaceAll(',', '.'));
    final stock = int.parse(_stockController.text.trim());
    final rawWeight = _weightController.text.trim().replaceAll(',', '.');
    final weight = rawWeight.isEmpty ? null : double.parse(rawWeight);

    final isSuccess = _isEdit
        ? await _viewmodel.updateProduct(
            id: widget.productData!.id,
            categoryId: _selectedCategoryId,
            name: _nameController.text,
            sku: _skuController.text,
            description: _descriptionController.text,
            price: price,
            stock: stock,
            weight: weight,
            isActive: _isActive,
            imageBytes: _selectedImageBytes,
            imageName: _selectedImageName,
          )
        : await _viewmodel.addProduct(
            categoryId: _selectedCategoryId,
            name: _nameController.text,
            sku: _skuController.text,
            description: _descriptionController.text,
            price: price,
            stock: stock,
            weight: weight,
            isActive: _isActive,
            imageBytes: _selectedImageBytes,
            imageName: _selectedImageName,
          );

    if (!mounted) return;

    if (isSuccess) {
      await StatusDialog.showSuccess(
        context,
        title: 'Berhasil',
        message: _isEdit
            ? 'Produk berhasil diperbarui!'
            : 'Produk baru berhasil ditambahkan!',
        buttonText: 'Oke',
        onConfirm: () {
          Navigator.pop(context, true);
        },
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Gagal',
        message: _viewmodel.errorMessage ??
            (_isEdit ? 'Gagal memperbarui produk.' : 'Gagal menambah produk baru.'),
        buttonText: 'Oke',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF111827),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: HighlightText(
          text: _isEdit ? 'Edit Produk' : 'Tambah Produk',
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLabel('Foto Produk (Opsional)'),
                _buildImagePicker(),
                const SizedBox(height: 16),

                _buildLabel('Nama Produk'),
                _buildTextField(
                  controller: _nameController,
                  hint: 'Masukkan nama produk',
                  icon: Icons.shopping_bag_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama produk tidak boleh kosong';
                    }
                    if (value.trim().length > 255) {
                      return 'Nama produk maksimal 255 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                _buildLabel('Kategori (Opsional)'),
                _buildCategoryDropdown(),
                const SizedBox(height: 16),

                _buildLabel('SKU'),
                _buildTextField(
                  controller: _skuController,
                  hint: 'Contoh: HP-SAM-A55-001',
                  icon: Icons.qr_code_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'SKU tidak boleh kosong';
                    }
                    if (value.trim().length > 100) {
                      return 'SKU maksimal 100 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Harga (Rp)'),
                          _buildTextField(
                            controller: _priceController,
                            hint: 'Contoh: 5499000',
                            icon: Icons.payments_outlined,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Harga wajib diisi';
                              }
                              final parsed = double.tryParse(
                                value.trim().replaceAll(',', '.'),
                              );
                              if (parsed == null || parsed < 0) {
                                return 'Harga tidak valid';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Stok'),
                          _buildTextField(
                            controller: _stockController,
                            hint: '0',
                            icon: Icons.inventory_2_outlined,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Stok wajib diisi';
                              }
                              final parsed = int.tryParse(value.trim());
                              if (parsed == null || parsed < 0) {
                                return 'Stok tidak valid';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                _buildLabel('Berat dalam kg (Opsional)'),
                _buildTextField(
                  controller: _weightController,
                  hint: 'Contoh: 0.25',
                  icon: Icons.scale_outlined,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return null;
                    final parsed = double.tryParse(
                      value.trim().replaceAll(',', '.'),
                    );
                    if (parsed == null || parsed < 0) {
                      return 'Berat harus berupa angka >= 0';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                _buildLabel('Deskripsi Produk (Opsional)'),
                _buildTextField(
                  controller: _descriptionController,
                  hint: 'Tulis spesifikasi atau deskripsi produk',
                  icon: Icons.notes_outlined,
                  maxLines: 3,
                ),
                const SizedBox(height: 16),

                SwitchListTile(
                  title: const Text('Status Produk'),
                  subtitle: Text(
                    _isActive ? 'Aktif (ditampilkan)' : 'Nonaktif (disembunyikan)',
                    style: TextStyle(
                      color: _isActive ? Colors.green : Colors.red,
                      fontSize: 12,
                    ),
                  ),
                  value: _isActive,
                  onChanged: (bool value) {
                    setState(() {
                      _isActive = value;
                    });
                  },
                ),

                const SizedBox(height: 16),

                ListenableBuilder(
                  listenable: _viewmodel,
                  builder: (context, _) {
                    return PrimaryButton(
                      text: _isEdit ? 'Simpan Perubahan' : 'Tambah Produk',
                      isLoading: _viewmodel.isActionLoading,
                      isFullWidth: true,
                      height: 50,
                      onPressed: _saveProduct,
                      backgroundColor: Theme.of(context).primaryColor,
                      textColor: Colors.white,
                    );
                  },
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    final existingImageUrl = widget.productData?.imageUrl;
    final hasExistingImage =
        _isEdit && existingImageUrl != null && existingImageUrl.trim().isNotEmpty;

    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 160,
          decoration: BoxDecoration(
            color: const Color(0xFFF1F3F6),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.mutedStroke),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: _selectedImageBytes != null
                ? Image.memory(
                    _selectedImageBytes!,
                    fit: BoxFit.contain,
                  )
                : hasExistingImage
                    ? ProductImage(
                        imageUrl: existingImageUrl,
                        height: 160,
                        borderRadius: BorderRadius.circular(13),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_photo_alternate_outlined,
                            size: 40,
                            color: Colors.grey[500],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Belum ada foto dipilih (maks. 2 MB)',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: PrimaryButton(
                text: _selectedImageBytes != null || hasExistingImage
                    ? 'Ganti Foto'
                    : 'Pilih Foto',
                icon: Icons.photo_library_outlined,
                isFullWidth: true,
                onPressed: _pickImage,
              ),
            ),
            if (_selectedImageBytes != null) ...[
              const SizedBox(width: 10),
              PrimaryButton(
                icon: Icons.close,
                backgroundColor: Theme.of(context).colorScheme.error,
                textColor: Colors.white,
                onPressed: () {
                  setState(() {
                    _selectedImageBytes = null;
                    _selectedImageName = null;
                  });
                },
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryDropdown() {
    return ListenableBuilder(
      listenable: _viewmodel,
      builder: (context, _) {
        final validCategoryId = _viewmodel.categories.any(
          (c) => c.id == _selectedCategoryId,
        )
            ? _selectedCategoryId
            : null;

        return DropdownButtonFormField<int?>(
          value: validCategoryId,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF6B7280),
          ),
          style: const TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF111827),
          ),
          decoration: InputDecoration(
            hintText: 'Pilih kategori',
            hintStyle: const TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14,
              color: Color(0xFF9CA3AF),
            ),
            prefixIcon: const Icon(
              Icons.category_outlined,
              color: Color(0xFF6B7280),
              size: 20,
            ),
            filled: true,
            fillColor: const Color(0xFFF1F3F6),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: Color(0xFF4B50D6),
                width: 1.5,
              ),
            ),
          ),
          items: [
            const DropdownMenuItem<int?>(
              value: null,
              child: Text('Tanpa Kategori'),
            ),
            ..._viewmodel.categories.map((category) {
              return DropdownMenuItem<int?>(
                value: category.id,
                child: Text(category.name),
              );
            }),
          ],
          onChanged: (int? newValue) {
            setState(() {
              _selectedCategoryId = newValue;
            });
          },
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFF111827),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
    int maxLines = 1,
    VoidCallback? onTap,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      readOnly: readOnly,
      maxLines: maxLines,
      onTap: onTap,
      style: const TextStyle(
        fontFamily: 'PlusJakartaSans',
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF111827),
      ),
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontSize: 14,
          color: Color(0xFF9CA3AF),
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.only(bottom: maxLines > 1 ? 36 : 0),
          child: Icon(icon, color: const Color(0xFF6B7280), size: 20),
        ),
        filled: true,
        fillColor: const Color(0xFFF1F3F6),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF4B50D6), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD32F2F), width: 1.2),
        ),
      ),
    );
  }
}
