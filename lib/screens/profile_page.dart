import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/profile_info_tile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isNotificationOn = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.basePutih,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              // 1. Lingkaran Avatar IM (Comic Yellow #F7D76B + Ink Black outline)
              Center(
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: AppColors.baseKuning,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryTeks,
                      width: 2.2,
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
                  child: Text(
                    'IM',
                    style: textTheme.headlineMedium?.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      color: AppColors.primaryTeks,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 2. Nama & Email
              Text(
                'Irfan Munawar',
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  height: 1.3,
                  color: AppColors.primaryTeks,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'sampleemail@gmail.com',
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: const Color(0xFF6B7280), // Text Secondary
                ),
              ),
              const SizedBox(height: 20),

              Divider(
                color: AppColors.mutedStroke.withValues(alpha: 0.4),
                thickness: 1,
              ),
              const SizedBox(height: 16),

              // 3. Tiga Tombol Aksi Bulat (Wishlist, Pesan, Lainnya)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _circleActionButton(Icons.favorite_border, () {}),
                  const SizedBox(width: 14),
                  _circleActionButton(Icons.chat_bubble_outline, () {}),
                  const SizedBox(width: 14),
                  _circleActionButton(Icons.more_horiz, () {}),
                ],
              ),
              const SizedBox(height: 24),

              // 4. Card Data Diri (Address, Gender, Phone Number)
              _profileSectionCard(
                children: [
                  const ProfileInfoTile(
                    icon: Icons.location_on_outlined,
                    label: 'Address lane',
                    value: 'Sample road, Sample',
                  ),
                  Divider(
                    color: AppColors.mutedStroke.withValues(alpha: 0.3),
                    height: 1,
                  ),
                  const ProfileInfoTile(
                    icon: Icons.male_outlined,
                    label: 'Gender',
                    value: 'Male',
                  ),
                  Divider(
                    color: AppColors.mutedStroke.withValues(alpha: 0.3),
                    height: 1,
                  ),
                  const ProfileInfoTile(
                    icon: Icons.phone_outlined,
                    label: 'Phone Number',
                    value: '0000000000',
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // 5. Card Pengaturan (Help Center, Notification, Log out)
              _profileSectionCard(
                children: [
                  ProfileInfoTile(
                    icon: Icons.info_outline,
                    label: 'Help Center',
                    onTap: () {},
                  ),
                  Divider(
                    color: AppColors.mutedStroke.withValues(alpha: 0.3),
                    height: 1,
                  ),
                  ProfileInfoTile(
                    icon: Icons.notifications_none,
                    label: 'Notification',
                    trailing: Switch(
                      value: _isNotificationOn,
                      activeThumbColor: AppColors.basePutih,
                      activeTrackColor: AppColors.primaryBiru,
                      onChanged: (val) {
                        setState(() {
                          _isNotificationOn = val;
                        });
                      },
                    ),
                  ),
                  Divider(
                    color: AppColors.mutedStroke.withValues(alpha: 0.3),
                    height: 1,
                  ),
                  ProfileInfoTile(
                    icon: Icons.logout,
                    label: 'Log out',
                    iconColor: AppColors.merahError,
                    iconBgColor: AppColors.baseError,
                    titleColor: AppColors.merahError,
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleActionButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.basePutih,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primaryTeks, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: AppColors.primaryTeks,
              offset: Offset(0, 2.5),
              blurRadius: 0,
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.primaryTeks, size: 20),
      ),
    );
  }

  Widget _profileSectionCard({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.basePutih,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primaryTeks, width: 1.8),
        boxShadow: const [
          BoxShadow(
            color: AppColors.primaryTeks,
            offset: Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}
