import 'package:flutter/material.dart';
import 'package:notebook/theme/app_colors.dart';

class CoralAccentPill extends StatelessWidget {
  final double width;

  const CoralAccentPill({super.key, this.width = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 4,
      decoration: BoxDecoration(
        color: AppColors.coral,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}
