import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/widgets/text_field.dart';

class EditProfileFieldSheet extends StatefulWidget {
  const EditProfileFieldSheet({
    super.key,
    required this.title,
    required this.label,
    required this.hint,
    required this.initialValue,
    required this.prefixIcon,
    required this.onSave,
  });

  final String title;
  final String label;
  final String hint;
  final String initialValue;
  final IconData prefixIcon;
  final Future<bool> Function(String value) onSave;

  @override
  State<EditProfileFieldSheet> createState() => _EditProfileFieldSheetState();
}

class _EditProfileFieldSheetState extends State<EditProfileFieldSheet> {
  late final TextEditingController fieldController;
  final FocusNode fieldFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    fieldController = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    super.dispose();
    fieldFocusNode.unfocus();
    fieldFocusNode.dispose();
    fieldController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(20, 8.5, 20, 16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 60,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.dragHandleColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: const EdgeInsets.only(bottom: 16),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.title,
                    style: GoogleFonts.figtree(
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                      color: AppColors.darkNavyText,
                    ),
                  ),
                  InkWell(
                    onTap: Get.back,
                    borderRadius: BorderRadius.circular(20),
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.close,
                        color: AppColors.lightNavyText,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                widget.label,
                style: GoogleFonts.figtree(
                  color: AppColors.darkNavyText,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 4),
              CustomTextField(
                controller: fieldController,
                focusNode: fieldFocusNode,
                prefixIcon: widget.prefixIcon,
                hint: widget.hint,
                autoFocused: false,
                inputAction: InputAction.done,
                minLines: 1,
                maxLines: 1,
              ),
              const SizedBox(height: 18),
              InkWell(
                onTap: () => widget.onSave(fieldController.text),
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: AppColors.primaryPurple,
                  ),
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      'Save changes',
                      style: GoogleFonts.figtree(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.whiteCards,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
