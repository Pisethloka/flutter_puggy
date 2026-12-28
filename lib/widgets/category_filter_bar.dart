import 'package:flutter/material.dart';
import 'package:notebook/models/note.dart';
import 'package:notebook/theme/app_colors.dart';

class CategoryFilterBar extends StatelessWidget {
  /// Horizontal category filter row ("All", "Personal", "Journal", ...).
  /// Uses `null` for selectedCategory to represent "All".
  final NoteCategory? selectedCategory;
  final ValueChanged<NoteCategory?> onSelected;

  const CategoryFilterBar({
    super.key,
    this.selectedCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    // Prepend 'null' ('All') in front of every enum value automatically
    final items = <NoteCategory?>[null, ...NoteCategory.values];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: items.map((category) {
          final isSelected = category == selectedCategory;
          final label = category?.label ?? 'All';

          return Padding(
            // Keep 16px spacing between tabs (no trailing gap on the last one)
            padding: EdgeInsets.only(right: category == items.last ? 0 : 16),
            child: GestureDetector(
              onTap: () => onSelected(category),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.only(bottom: 6),
                decoration: BoxDecoration(
                //   Transparent 2px border on inactive tabs prevents text shifting
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected ? AppColors.coral : Colors.transparent,
                      width: 2
                    )
                  )
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
