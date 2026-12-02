import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ProfileInfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final Color? iconColor;
  final Color? iconBgColor;
  final Color? titleColor;
  final Widget? trailing;
  final VoidCallback? onTap;

  const ProfileInfoTile({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.iconColor,
    this.iconBgColor,
    this.titleColor,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 2),
        onTap: onTap,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconBgColor ?? AppColors.baseAbu,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: iconColor ?? const Color(0xFF6B7280),
            size: 20,
          ),
        ),
        title: Text(
          label,
          style: value != null
              ? textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                  color: const Color(0xFF6B7280),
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
                padding: const EdgeInsets.only(top: 2),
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
