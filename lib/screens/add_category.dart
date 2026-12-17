import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/data/models/category_model.dart';
import 'package:uas_mobile_lanjut/viewmodels/category_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';

class AddCategoryPage extends StatefulWidget {
  final CategoryModel? categoryData;

  const AddCategoryPage({
    super.key,
    this.categoryData,
  });

  @override
  State<AddCategoryPage> createState() => _AddCategoryPageState();
}

class _AddCategoryPageState extends State<AddCategoryPage> {
  final _formKey = GlobalKey<FormState>();
  final CategoryViewmodel _viewmodel = CategoryViewmodel();
  bool get _isEdit => widget.categoryData != null;

  late TextEditingController _categoryNameController;
  late TextEditingController _descriptionController;
  bool _isActive = true;
  
  @override
  void initState() {
    super.initState();
    final category = widget.categoryData;

    _categoryNameController = TextEditingController(
      text: category?.name ?? '',
    );

    _descriptionController = TextEditingController(
      text: category?.description ?? '', 
    );

    _isActive = category?.isActive ?? true;
  }

  @override
  void dispose() {
    _viewmodel.dispose();
    _categoryNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveCategory() async {
    if (!_formKey.currentState!.validate()) return;

    final isSuccess = _isEdit ? await _viewmodel.updateCategory(
      id: widget.categoryData!.id,
      name: _categoryNameController.text,
      description: _descriptionController.text,
      isActive: _isActive,
    ): await _viewmodel.addCategory(
      name: _categoryNameController.text,
      description: _descriptionController.text,
      isActive: _isActive,
    );

    if (!mounted) return;

    if (isSuccess) {
      await StatusDialog.showSuccess(
        context,
        title: 'Berhasil',
        message: _isEdit ? 'Kategori berhasil diupdate!' : 'Kategori baru berhasil ditambahkan!',
        buttonText: 'Oke',
        onConfirm: () {
          Navigator.pop(context, true); 
        },
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Gagal',
        message: _viewmodel.errorMessage ?? (_isEdit ? 'Gagal mengubah kategori' : 'Gagal menambah kategori baru.'),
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
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF111827), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: HighlightText(
          text: _isEdit ? 'Edit Kategori' : 'Tambah Kategori',
        )
        ,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLabel('Nama Kategori'),
                _buildTextField(
                  controller: _categoryNameController,
                  hint: 'Masukkan nama kategori',
                  icon: Icons.category_outlined,
                ),
                const SizedBox(height: 16),

                _buildLabel('Deskripsi Kategori'),
                _buildTextField(
                  controller: _descriptionController,
                  hint: 'Contoh: Paket hadiah, birthday box, dan custom cake',
                  icon: Icons.notes_outlined,
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                
                SwitchListTile(
                  title: const Text('Status Kategori'),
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
                  }
                  ),

                const SizedBox(height: 16),

                ListenableBuilder(
                  listenable: _viewmodel,
                  builder: (context, _) {
                    return PrimaryButton(
                      text: _isEdit ? 'Simpan Perubahan' : 'Tambah Kategori',
                      isLoading: _viewmodel.isActionLoading,
                      isFullWidth: true,
                      height: 50,
                      onPressed: _saveCategory,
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

  // reuseable widget
  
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
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Field ini tidak boleh kosong';
        }
        return null;
      },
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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