import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/core/constants/app_route.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/screens/edit_profile_page.dart';
import 'package:uas_mobile_lanjut/viewmodels/profile_viewmodel.dart';
import 'package:uas_mobile_lanjut/widgets/primary_button.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uas_mobile_lanjut/widgets/status_dialog.dart';
import '../data/models/profile_model.dart'; 
import '../data/models/user_model.dart';
import 'dart:typed_data';
import '../theme/app_colors.dart';
import '../widgets/highlight_text.dart';
import '../widgets/profile_info_tile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
  }

  class  _ProfilePageState extends State<ProfilePage> {
    final ProfileViewmodel _viewmodel = ProfileViewmodel();

    final ImagePicker _picker = ImagePicker();
  

    @override
    void initState(){
      super.initState();
      _viewmodel.getProfile();
    }

    @override
    void dispose(){
      _viewmodel.dispose();
      super.dispose();
    }


    String _getInitials(String name) {
      final parts = name.trim().split(RegExp(r'\s+'));
      if (parts.isEmpty || parts.first.isEmpty) return 'U';
      if (parts.length == 1) return parts.first[0].toUpperCase();
      return (parts[0][0] + parts[1][0]).toUpperCase();
    }

    String _capitalize(String text) {
      if (text.isEmpty) return '';
      return text[0].toUpperCase() + text.substring(1);
    }

    String _formatGender(String? gender) {
      if (gender == 'male') return 'Laki-laki';
      if (gender == 'female') return 'Perempuan';
      return '-';
    }

    String _formatBirthDate(String? rawDate){
      if (rawDate == null || rawDate.isEmpty) return '-';
      final date = DateTime.tryParse(rawDate);
      if (date == null) return rawDate;
      const bulan = [
        'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
      ];

      return '${date.day} ${bulan[date.month - 1]} ${date.year}';
    }


    String _formatAddress(ProfileModel? profile) {
      if (profile == null) return '-';
      final parts = [
        profile.address,
        profile.city,
        profile.province,
        profile.postalCode,
      ].where((e) => e != null && e.trim().isNotEmpty).toList();
      return parts.isEmpty ? '-' : parts.join(', ');
    }

    String? _resolveAvatarUrl(String? avatar){
      if (avatar == null || avatar.trim().isEmpty) return null;
      if(avatar.startsWith('http://') || avatar.startsWith('https://')){
        return avatar;
      }
      const host = 'https://mola.forloop.my.id';
      if (avatar.startsWith('/')) return '$host$avatar';
      return '$host/storage/$avatar';
    }

    void _showAvatarOptions(){
      final hasAvatar = _resolveAvatarUrl(_viewmodel.profile?.avatar) != null;

      showModalBottomSheet(
        context: context,
        backgroundColor: AppColors.basePutih,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))
        ),
        builder: (sheetContext) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(sheetContext), 
                        icon: Icon(Icons.close, color: AppColors.primaryTeks,)
                      ),
                      Text(
                        'Foto Profile',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryTeks
                        ),
                      ),
                      hasAvatar ? IconButton(
                        icon: Icon (
                          Icons.delete_outline,
                          color: AppColors.merahError
                        ),
                        onPressed: (){
                          Navigator.pop(sheetContext);
                          _confirmDeleteAvatar();
                        },
                      )
                      : const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 8,),
                  ListTile(
                    leading: const Icon(
                    Icons.photo_library_outlined,
                    color: AppColors.primaryTeks,
                    ),
                    title: Text(
                      'Galeri',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:  BorderRadius.circular(12)
                    ),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _pickAndPreviewAvatar();
                    },
                  ),
                ]
              ),
              
            )
          );
        }
      );
    }

    Future<void> _pickAndPreviewAvatar() async {
      final XFile? picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80
      );
      if(picked == null) return;
      
      final Uint8List bytes = await picked.readAsBytes();
      if (!mounted) return;

      final bool? confirm = await showDialog(
        context: context, 
        barrierDismissible: false,
        builder: (dialogContext) {
          return Dialog(
            backgroundColor: AppColors.basePutih,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(24),
              side: BorderSide(color: AppColors.primaryTeks, width: 2.5)
            ),
            child: Padding(
              padding: EdgeInsetsGeometry.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Preview Foto Profile',
                    style: Theme.of(context).textTheme.headlineSmall
                  ),
                  const SizedBox(height: 20,),

                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primaryTeks, width: 2.5)
                    ),
                    child: ClipOval(
                      child: Image.memory(
                        bytes,
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover
                      ),
                    ),
                  ),
                  const SizedBox(height: 12,),
                  Text(
                    'Gunakan foto ini sebagai foto profile?',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Colors.black),
                  ),
                  const SizedBox(height: 24,),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          text: 'Batal',
                          isFullWidth: true,
                          backgroundColor: AppColors.basePutih,
                          textColor: AppColors.primaryTeks,
                          onPressed: () => Navigator.pop(dialogContext, false),
                        ),
                      ),
                      const SizedBox(width: 12,),
                      Expanded(
                        child: PrimaryButton(
                          text: 'Simpan',
                          isFullWidth: true,
                          backgroundColor: AppColors.primaryBiru,
                          textColor: AppColors.basePutih,
                          onPressed: () => Navigator.pop(dialogContext, true),
                        ),
                      )
                    ]
                  )
                ],
              ), 
            ),
          );
        }
      );

      if(confirm != true) return;

      final isSuccess = await _viewmodel.uploadAvatar(
        fileBytes: bytes,
        fileName: picked.name
      );
      
      if(!mounted) return;

      if(isSuccess){
        await StatusDialog.showSuccess(
          context,
          title: 'Berhasil',
          message: 'Foto profile berhasil diperbarui!',
          buttonText: 'Oke'
        );
      } else {
        await StatusDialog.showError(
          context,
          title: 'Gagal',
          message: _viewmodel.errorMessage ?? 'Gagal mengunggah foto profil',
          buttonText: 'Oke'
        );
      }
    }

    Future<void> _confirmDeleteAvatar() async {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text('Hapus foto profile?'),
          content: Text('Yakin ingin menghapus foto profile kamu?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text('Batal'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                'Hapus',
                style: TextStyle(color: AppColors.merahError),
              ),
            )
          ],
        )
      );

      if (confirm != true) return;

      final isSuccess = await _viewmodel.deleteAvatar();
      if (!mounted) return;

      if (isSuccess){
        await StatusDialog.showSuccess(
          context,
          title: 'Berhasil',
          message: 'Foto profil berhasil dihapus!',
          buttonText: 'Oke'
        );
      } else {
        await StatusDialog.showError(
          context,
          title: 'Gagal',
          message: _viewmodel.errorMessage ?? 'Gagal menghapus foto profil.',
          buttonText: 'Oke'
        );
      }
    }

  // Future<void> _onLogoutPressed() async {
  //   final confirm = await showDialog<bool>(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: Text("Keluar"),
  //       content:  Text('Yakin ingin keluar dari akun ini?'),
  //     actions: [
  //       PrimaryButton(
  //         text: 'Batal',
  //         onPressed: () => Navigator.pop(context, false),
  //       ),
  //       PrimaryButton(
  //         text: "Keluar",
  //         onPressed: () => Navigator.pop(context, true),
  //       )
  //     ]
  //     ),
  //   );

  //   if(confirm != true) return;

  //   // await _viewmodel.logout();

  //   if(!mounted) return;

  //   Navigator.pushNamedAndRemoveUntil(
  //     context,
  //     AppRoutes.login,
  //     (route) => false
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: AppColors.basePutih,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/decorations/top.png',
                width: 200,
                cacheWidth: 400,
                opacity: const AlwaysStoppedAnimation(0.55),
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          ),

          SafeArea(
            child: ListenableBuilder(
              listenable: _viewmodel,
              builder: (context, __){
                if(_viewmodel.isLoading){
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if(_viewmodel.state == ViewState.error){
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_viewmodel.errorMessage ?? 'Gagal Memuat Profile'),
                        const SizedBox(height: 12,),
                        ElevatedButton(
                          onPressed: _viewmodel.getProfile,
                          child: const Text('Coba Lagi')
                          )
                      ],
                    ),
                  );
                }

              final currentUser = _viewmodel.user;
              final currentProfile = _viewmodel.profile;
              final avatarUrl = _resolveAvatarUrl(currentProfile?.avatar);

              if (currentUser == null) {
                return const SizedBox.shrink();
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  children: [
                    // 1. Judul Halaman "Profil" dengan stabilo HighlightText
                    Center(
                      child: HighlightText(
                        text: 'Profil',
                        highlightHeight: 10,
                        style: textTheme.headlineMedium?.copyWith(
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                          color: AppColors.primaryTeks,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // 2. Avatar Inisial + Dekorasi Burst + Ikon Kamera
                    Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            top: -12,
                            left: -22,
                            child: Transform.rotate(
                              angle: -0.65,
                              child: Image.asset(
                                'assets/decorations/burst.png',
                                width: 28,
                                cacheWidth: 100,
                                errorBuilder: (_, _, _) =>
                                    const SizedBox.shrink(),
                              ),
                            ),
                          ),
                          Container(
                            width: 92,
                            height: 92,
                            decoration: BoxDecoration(
                              color: AppColors.baseKuning,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primaryTeks,
                                width: 2.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppColors.primaryTeks,
                                  offset: Offset(0, 3),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: _viewmodel.isAvatarLoading ? const SizedBox(
                              width: 28,
                              height: 28,
                              child: CircularProgressIndicator(strokeWidth: 2.5,),
                            ) : avatarUrl != null ? ClipOval(
                              child: Image.network(
                                avatarUrl,
                                width: 92,
                                height: 92,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Text(
                                    _getInitials(currentUser.name),
                                    style: textTheme.headlineMedium?.copyWith(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.primaryTeks
                                    ),
                                  );
                                }
                              ),
                            ) : Text(
                              _getInitials(currentUser.name),
                              style: textTheme.headlineMedium?.copyWith(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primaryTeks
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: GestureDetector(
                              onTap: _viewmodel.isAvatarLoading ? null : _showAvatarOptions,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryBiru,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.primaryTeks,
                                    width: 1.8,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.camera_alt_outlined,
                                  color: AppColors.basePutih,
                                  size: 15,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      currentUser.name,
                      style: textTheme.titleMedium?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                        color: AppColors.primaryTeks,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      currentUser.email,
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 14),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.baseKuning,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: AppColors.primaryTeks,
                              width: 1.5,
                            ),
                          ),
                          child: Text(
                            _capitalize(currentUser.role),
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryTeks,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: currentUser.isActive
                                ? AppColors.baseSukses
                                : AppColors.baseError,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: AppColors.primaryTeks,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: currentUser.isActive
                                      ? AppColors.hijauSukses
                                      : AppColors.merahError,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                currentUser.isActive ? 'Aktif' : 'Nonaktif',
                                style: textTheme.bodySmall?.copyWith(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: currentUser.isActive
                                      ? AppColors.hijauSukses
                                      : AppColors.merahError,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),

                    _profileComicCard(
                      children: [
                        ProfileInfoTile(
                          icon: Icons.phone_outlined,
                          label: 'Nomor Telepon',
                          value: currentUser.phone.isNotEmpty
                              ? currentUser.phone
                              : '-',
                        ),
                        _thinDivider(),
                        ProfileInfoTile(
                          icon: Icons.male_outlined,
                          label: 'Jenis Kelamin',
                          value: _formatGender(currentProfile?.gender),
                        ),
                        _thinDivider(),
                        ProfileInfoTile(
                          icon: Icons.calendar_today_outlined,
                          label: 'Tanggal Lahir',
                          value: _formatBirthDate(currentProfile?.birthDate),
                        ),
                        _thinDivider(),
                        ProfileInfoTile(
                          icon: Icons.location_on_outlined,
                          label: 'Alamat',
                          value: _formatAddress(currentProfile),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    _profileComicCard(
                      children: [
                        ProfileInfoTile(
                          icon: Icons.edit_note_outlined,
                          label: 'Edit Profil',
                          showCircleIcon: false,
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.primaryTeks,
                            size: 20,
                          ),
                          onTap: () async {
                            if(_viewmodel.result == null) return;

                            final upload = await Navigator.push<bool>(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditProfilePage(
                                  profileData: _viewmodel.result!
                                )
                              )
                            );

                            if(upload==true){
                              _viewmodel.getProfile();
                            }
                          },
                        ),
                        _thinDivider(),
                        ProfileInfoTile(
                          icon: Icons.logout,
                          label: 'Keluar',
                          showCircleIcon: false,
                          iconColor: AppColors.merahError,
                          titleColor: AppColors.merahError,
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.merahError,
                            size: 20,
                          ),
                          onTap: (){},
                        ),
                      ],
                    ),
                  ],
                ),
              );
              }
            ),
          ),
        ],
      ),

      // 7. Bottom Navigation Bar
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
            _navItem(context, Icons.home_outlined, 'Beranda'),
            _navItem(context, Icons.menu_book_outlined, 'Katalog'),
            _cartNavItem(context, 3),
            _activeProfileNavItem(context),
          ],
        ),
      ),
    );
  }

  Widget _thinDivider() {
    return Divider(
      color: AppColors.mutedStroke.withValues(alpha: 0.35),
      height: 1,
    );
  }

  Widget _profileComicCard({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.basePutih,
        borderRadius: BorderRadius.circular(20),
        border: const Border(
          top: BorderSide(width: 2, color: AppColors.primaryTeks),
          bottom: BorderSide(width: 5, color: AppColors.primaryTeks),
          left: BorderSide(width: 2, color: AppColors.primaryTeks),
          right: BorderSide(width: 5, color: AppColors.primaryTeks),
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _navItem(BuildContext context, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 22,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _cartNavItem(BuildContext context, int count) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: 22,
            ),
            if (count > 0)
              Positioned(
                right: -6,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBiru,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$count',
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
        const SizedBox(height: 4),
        Text(
          'Keranjang',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _activeProfileNavItem(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.baseKuning,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primaryTeks, width: 1.5),
          ),
          child: const Icon(
            Icons.person_outline,
            color: AppColors.primaryTeks,
            size: 18,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Profil',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            height: 1.2,
            color: AppColors.primaryTeks,
          ),
        ),
      ],
    );
  }
}
