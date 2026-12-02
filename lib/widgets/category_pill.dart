import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/models/task_model.dart';

List<Color> getCategoryColor(Category category) {
  switch (category) {
    case Category.health:
      return [AppColors.healthBackgroundColor, AppColors.healthIndicatorColor];
    case Category.learning:
      return [
        AppColors.learningBackgroundColor,
        AppColors.learningIndicatorColor,
      ];
    case Category.personal:
      return [
        AppColors.personalBackgroundColor,
        AppColors.personalIndicatorColor,
      ];
    default:
      return [AppColors.workBackgroundColor, AppColors.workIndicatorColor];
  }
}

String _capitalizeCategory(String name) {
  if (name.isEmpty) return name;
  return '${name[0].toUpperCase()}${name.substring(1)}';
}

Widget categoryPill(Category category) {
  final Color backgroundColor = getCategoryColor(category)[0];
  final Color indicatorColor = getCategoryColor(category)[1];
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 7,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: indicatorColor,
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        Text(
          _capitalizeCategory(category.name),
          style: GoogleFonts.figtree(
            color: AppColors.darkNavyText,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
