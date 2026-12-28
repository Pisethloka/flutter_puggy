import 'package:flutter/material.dart';
import 'package:notebook/theme/app_colors.dart';
import 'package:notebook/theme/app_theme.dart';

class MorrowBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const MorrowBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _tabs = [
    (label: 'Notes', icon: Icons.description_outlined),
    (label: 'Search', icon: Icons.search),
    (label: 'Settings', icon: Icons.settings_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(_tabs.length, (index) {
              final tab = _tabs[index];
              final isSelected = index == currentIndex;
              final color = isSelected ? AppColors.crimson : AppColors.muted;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onTap(index),
                  // Makes the entire 1/3 tab area tappable, not just the icon/text
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    decoration: BoxDecoration(
                      // Keep a transparent 2px border on inactive tabs so icons
                      // never jump up/down by 2px when switching tabs.
                      border: Border(
                        top: BorderSide(
                          color: isSelected
                              ? AppColors.crimson
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(tab.icon, size: 18, color: color),
                        const SizedBox(height: 4),
                        Text(
                          tab.label,
                          style: AppTheme.label.copyWith(color: color),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
