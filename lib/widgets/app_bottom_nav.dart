import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/theme/app_colors.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int cartCount;
  final bool isAdmin;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartCount = 0,
    this.isAdmin = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.basePutih,
        border: Border(
          top: BorderSide(
            color: AppColors.mutedStroke.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                label: 'Beranda',
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),

              _NavItem(
                icon: Icons.shopping_cart_outlined,
                label: 'Keranjang',
                isActive: currentIndex == 1,
                badgeCount: cartCount,
                onTap: () => onTap(1),
              ),

              if (isAdmin) ... [
                _NavItem(
                  icon: Icons.list,
                  label: 'Produk',
                  isActive: currentIndex == 2,
                  onTap: () => onTap(2),
                ),

                _NavItem(
                  icon: Icons.category_outlined,
                  label: 'Kategori',
                  isActive: currentIndex == 3,
                  onTap: () => onTap(3),
                ),

                _NavItem(
                  icon: Icons.person_outline,
                  label: 'Profil',
                  isActive: currentIndex == 4,
                  onTap: () => onTap(4),
                ),
              ] else ... [
                _NavItem(
                  icon: Icons.person_outline,
                  label: 'Profil',
                  isActive: currentIndex == 2,
                  onTap: () => onTap(2),
                ),
                
              ]



            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final int badgeCount;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    this.badgeCount = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final Widget iconWidget = isActive
        ? Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.baseKuning,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primaryTeks, width: 1.5),
            ),
            child: Icon(
              icon,
              color: AppColors.primaryTeks,
              size: 18,
            ),
          )
        : Icon(
            icon,
            color: colorScheme.onSurfaceVariant,
            size: 22,
          );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                iconWidget,
                if (badgeCount > 0)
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
                        '$badgeCount',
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
            SizedBox(height: isActive ? 2 : 4),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
                height: 1.2,
                color: isActive
                    ? AppColors.primaryTeks
                    : colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
