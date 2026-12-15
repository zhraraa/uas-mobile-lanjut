import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/data/models/profile_model.dart';
import 'package:uas_mobile_lanjut/viewmodels/profile_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/highlight_text.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';

class EditProfilePage extends StatefulWidget {
  final ProfileResponseModel profileData;

  const EditProfilePage({
    super.key,
    required this.profileData,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final ProfileViewmodel _viewmodel = ProfileViewmodel();

  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _birthDateController;
  late TextEditingController _addressController;
  late TextEditingController _provinceController;
  late TextEditingController _cityController;
  late TextEditingController _postalCodeController;

  String? _selectedGender;
  final List<String> _genderOptions = ['male', 'female'];

  @override
  void initState() {
    super.initState();
    final user = widget.profileData.user;
    final profile = widget.profileData.profile;
    final parsedBirthDate = profile?.birthDate != null
    ? DateTime.tryParse(profile!.birthDate!)
    : null;

    _fullNameController = TextEditingController(
      text: profile?.fullName ?? user?.name ?? '',
    );

    _emailController = TextEditingController(
      text: user?.email ?? '', 
    );

    _phoneController = TextEditingController(
      text: user?.phone ?? '', 
    );
    
    _provinceController = TextEditingController(
      text: profile?.province ?? '', 
    );

    _cityController = TextEditingController(
      text: profile?.city ?? '', 
    );

    _postalCodeController = TextEditingController(
      text: profile?.postalCode ?? '', 
    );

    if (profile?.gender != null && _genderOptions.contains(profile!.gender)) {
      _selectedGender = profile.gender;
    }

    _birthDateController = TextEditingController(
        text: parsedBirthDate != null
        ?
        '${parsedBirthDate.year}-${parsedBirthDate.month.toString().padLeft(2, '0')}-${parsedBirthDate.day.toString().padLeft(2, '0')}'
      : '',
    );

    _addressController = TextEditingController(
      text: profile?.address ?? '',
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _birthDateController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _provinceController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF4B50D6),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        final formattedDate =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
        _birthDateController.text = formattedDate;
      });
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final isSuccess = await _viewmodel.updateProfile(
      fullName: _fullNameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      gender: _selectedGender ?? 'male',
      birthDate: _birthDateController.text,
      address: _addressController.text,
      city: _cityController.text,
      province: _provinceController.text,
      postalCode: _postalCodeController.text,
    );

    if (!mounted) return;

    if (isSuccess) {
      await StatusDialog.showSuccess(
        context,
        title: 'Berhasil',
        message: 'Perubahan profil berhasil disimpan!',
        buttonText: 'Oke',
        onConfirm: () {
          Navigator.pop(context, true); 
        },
      );
    } else {
      await StatusDialog.showError(
        context,
        title: 'Gagal',
        message: _viewmodel.errorMessage ?? 'Gagal menyimpan perubahan.',
        buttonText: 'Oke',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF111827), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: HighlightText(
          text: 'Edit Profile',
        )
        ,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLabel('Display Name'),
                _buildTextField(
                  controller: _fullNameController,
                  hint: 'Masukkan nama lengkap',
                  icon: Icons.person_outline_rounded,
                ),
                const SizedBox(height: 16),

                _buildLabel('Email'),
                _buildTextField(
                  controller: _emailController,
                  hint: 'Masukkan email',
                  icon: Icons.alternate_email_rounded,
                ),
                const SizedBox(height: 16),

                _buildLabel('Nomor Telepon'),
                _buildTextField(
                  controller: _phoneController,
                  hint: 'Contoh: 081234567890',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 16),

                _buildLabel('Jenis Kelamin'),
                _buildGenderDropdown(),
                const SizedBox(height: 16),

                _buildLabel('Tanggal Lahir'),
                _buildTextField(
                  controller: _birthDateController,
                  hint: 'Pilih tanggal lahir',
                  icon: Icons.calendar_today_outlined,
                  readOnly: true,
                  onTap: _selectDate,
                ),
                const SizedBox(height: 16),

                _buildLabel('Alamat'),
                _buildTextField(
                  controller: _addressController,
                  hint: 'Masukkan alamat lengkap',
                  icon: Icons.location_on_outlined,
                  maxLines: 3,
                ),
                const SizedBox(height: 16,),
                _buildLabel('Kota/Kabupaten'),
                _buildTextField(
                  controller: _cityController,
                  hint: 'Contoh: Bandar Lampung',
                  icon: Icons.location_city_outlined,
                ),
                const SizedBox(height: 16,),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Provinsi'),
                          _buildTextField(
                            controller: _provinceController,
                            hint: 'Contoh: Lampung',
                            icon: Icons.location_city_outlined,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Kode Pos'),
                          _buildTextField(
                            controller: _postalCodeController,
                            hint: '5 digit kode pos',
                            icon: Icons.local_post_office_outlined,
                            keyboardType: TextInputType.number,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                ListenableBuilder(
                  listenable: _viewmodel,
                  builder: (context, _) {
                    return PrimaryButton(
                      text: 'Simpan Perubahan',
                      isLoading: _viewmodel.isLoading,
                      isFullWidth: true,
                      height: 50,
                      onPressed: _saveProfile,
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

  Widget _buildGenderDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedGender,
      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF6B7280)),
      style: const TextStyle(
        fontFamily: 'PlusJakartaSans',
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF111827),
      ),
      decoration: InputDecoration(
        hintText: 'Pilih jenis kelamin',
        hintStyle: const TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontSize: 14,
          color: Color(0xFF9CA3AF),
        ),
        prefixIcon: const Icon(Icons.male_rounded, color: Color(0xFF6B7280), size: 20),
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
      ),
      items: _genderOptions.map((String gender) {
        return DropdownMenuItem<String>(
          value: gender,
          child: Text(gender == 'male' ? 'Laki-laki' : 'Perempuan'),
        );
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _selectedGender = newValue;
        });
      },
      validator: (value) => value == null ? 'Pilih jenis kelamin' : null,
    );
  }

}