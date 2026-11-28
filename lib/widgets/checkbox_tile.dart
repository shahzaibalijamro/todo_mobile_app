import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';

class AppCheckBoxTile extends StatelessWidget {
  final RxBool value;
  const AppCheckBoxTile({
    super.key,
    required this.value,
    required this.onChanged,
    this.text,
  });
  final Function(bool? value) onChanged;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Obx(
          () => Checkbox(
            value: value.value,
            onChanged: onChanged,
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            activeColor: AppColors.primaryPurple,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(6),
            ),
            side: const BorderSide(color: AppColors.lightNavyText, width: 2),
          ),
        ),
        if (text != null) ...[
          Text(
            text!,
            style: GoogleFonts.figtree(
              color: AppColors.lightText,
              fontWeight: FontWeight.w400,
              fontSize: 13.5,
              height: 1,
            ),
          ),
        ],
      ],
    );
  }
}
