import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ProfileInfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final Color? iconColor;
  final Color? titleColor;
  final bool showCircleIcon;
  final Widget? trailing;
  final VoidCallback? onTap;

  const ProfileInfoTile({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.iconColor,
    this.titleColor,
    this.showCircleIcon = true,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 4),
        onTap: onTap,
        leading: showCircleIcon
            ? Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.basePutih,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primaryTeks, width: 1.4),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? AppColors.primaryTeks,
                  size: 18,
                ),
              )
            : Icon(icon, color: iconColor ?? AppColors.primaryTeks, size: 22),
        title: Text(
          label,
          style: value != null
              ? textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                  color: colorScheme.onSurfaceVariant,
                )
              : textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                  color: titleColor ?? AppColors.primaryTeks,
                ),
        ),
        subtitle: value != null
            ? Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text(
                  value!,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                    color: AppColors.primaryTeks,
                  ),
                ),
              )
            : null,
        trailing: trailing,
      ),
    );
  }
}
