import 'package:flutter/material.dart';
import 'package:notebook/theme/app_colors.dart';
import 'package:notebook/theme/app_theme.dart';

class UnderlineInputField extends StatelessWidget {
  final String? label;
  final String hintText;
  final IconData icon;
  final TextEditingController? controller;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  const UnderlineInputField({
    super.key,
    this.label,
    required this.hintText,
    required this.icon,
    this.controller,
    required this.obscureText,
    this.suffixIcon,
    this.onChanged,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!, style: AppTheme.label.copyWith(color: AppColors.ink)),
          const SizedBox(height: 6),
        ],
        Container(
          padding: const EdgeInsets.only(bottom: 6),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: AppColors.muted),
              const SizedBox(width: 8),
              Container(width: 1, height: 16, color: AppColors.border),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscureText,
                  onChanged: onChanged,
                  style: AppTheme.body,
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: AppTheme.body.copyWith(
                      color: AppColors.muted.withValues(alpha: 0.4),
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                  ),
                ),
              ),
              if (suffixIcon != null) suffixIcon!,
            ],
          ),
        ),
      ],
    );
  }
}
