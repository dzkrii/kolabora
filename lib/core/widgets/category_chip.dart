import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.category,
    this.selected = false,
    this.onTap,
    this.small = false,
  });

  final String category;
  final bool selected;
  final VoidCallback? onTap;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final icon = _iconFor(category);
    final color = _colorFor(category);

    final backgroundColor = selected ? color.withValues(alpha: 0.15) : AppColors.grey100;
    final foregroundColor = selected ? color : AppColors.grey700;
    final borderColor = selected ? color : Colors.transparent;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(
          horizontal: small ? 8 : 12,
          vertical: small ? 4 : 6,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: small ? 12 : 14, color: foregroundColor),
            SizedBox(width: small ? 4 : 6),
            Text(
              _labelFor(category),
              style: TextStyle(
                fontSize: small ? 11 : 12,
                fontWeight: FontWeight.w600,
                color: foregroundColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconFor(String category) {
    return switch (category.toLowerCase()) {
      'fotografi' => Icons.camera_alt_outlined,
      'desain' => Icons.palette_outlined,
      'video' => Icons.videocam_outlined,
      'sosmed' => Icons.thumb_up_outlined,
      'copywriting' => Icons.article_outlined,
      'musik' => Icons.music_note_outlined,
      _ => Icons.work_outline,
    };
  }

  Color _colorFor(String category) {
    return switch (category.toLowerCase()) {
      'fotografi' => AppColors.catFotografi,
      'desain' => AppColors.catDesain,
      'video' => AppColors.catVideo,
      'sosmed' => AppColors.catSosmed,
      'copywriting' => AppColors.catCopywriting,
      'musik' => AppColors.catMusik,
      _ => AppColors.primary,
    };
  }

  String _labelFor(String category) {
    final idx = AppConstants.categoryValues.indexOf(category.toLowerCase());
    if (idx >= 0) return AppConstants.categories[idx];
    return category;
  }
}
