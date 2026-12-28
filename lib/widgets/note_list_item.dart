import 'package:flutter/material.dart';
import 'package:notebook/models/note.dart';
import 'package:notebook/theme/app_colors.dart';
import 'package:notebook/theme/app_theme.dart';

class NoteListItem extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final bool showCategory; // True on Home, false on search

  const NoteListItem({
    super.key,
    required this.note,
    required this.onTap,
    required this.showCategory,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title on the left, relative date ("Today") on the right
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: Text(
                    note.title,
                    style: AppTheme.noteTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
                Text(note.formattedDate, style: AppTheme.label),
              ],
            ),
            const SizedBox(height: 4),

            // 2 lines body preview
            Text(
              note.preview,
              style: AppTheme.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            //   Optional coral dot + crimson category tag
            if (showCategory) ...[
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.coral,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    note.category.label,
                    style: AppTheme.label.copyWith(color: AppColors.crimson),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
