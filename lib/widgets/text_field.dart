import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/constants/colors.dart';

enum InputAction { next, done }

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final int minLines;
  final int maxLines;
  final bool autoFocused;
  final bool isPassword;
  final IconData? prefixIcon;
  final FocusNode? focusNode;
  final InputAction inputAction;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.minLines = 1,
    this.maxLines = 1,
    this.autoFocused = false,
    this.isPassword = false,
    this.prefixIcon,
    this.focusNode,
    this.inputAction = InputAction.done,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool isObscured;
  FocusNode effectiveFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    isObscured = widget.isPassword;
    if (widget.focusNode != null) {
      effectiveFocusNode.dispose();
      effectiveFocusNode = widget.focusNode!;
    }
  }

  Widget? getPasswordIcon() {
    if (widget.isPassword) {
      if (isObscured) {
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: IconButton(
            onPressed: () {
              setState(() {
                isObscured = !isObscured;
              });
            },
            icon: const Icon(
              Icons.visibility_off_outlined,
              color: AppColors.lightNavyText,
              size: 21,
            ),
          ),
        );
      } else {
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: IconButton(
            onPressed: () {
              setState(() {
                isObscured = !isObscured;
              });
            },
            icon: const Icon(
              Icons.visibility_outlined,
              color: AppColors.lightNavyText,
              size: 21,
            ),
          ),
        );
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5.0),
      child: TextField(
        onTapOutside: (event) {
          effectiveFocusNode.unfocus();
        },
        textInputAction: widget.inputAction == InputAction.next
            ? TextInputAction.next
            : TextInputAction.done,
        focusNode: effectiveFocusNode,
        obscureText: isObscured,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        controller: widget.controller,
        cursorColor: AppColors.mutedText,
        textAlignVertical: TextAlignVertical.center,
        cursorHeight: 16,
        autofocus: widget.autoFocused,
        style: GoogleFonts.figtree(
          color: AppColors.darkNavyText,
          fontSize: 14.6,
          fontWeight: const FontWeight(500),
        ),
        decoration: InputDecoration(
          prefixIcon: widget.prefixIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: Icon(
                    widget.prefixIcon,
                    color: AppColors.lightNavyText,
                    size: 21,
                  ),
                )
              : null,
          suffixIcon: getPasswordIcon(),
          // contentPadding: const EdgeInsets.only(left: 20),
          filled: true,
          border: InputBorder.none,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: AppColors.dragHandleColor,
              width: 0.5,
            ),
          ),
          fillColor: AppColors.whiteCards,
          hintText: widget.hint,
          hintStyle: GoogleFonts.figtree(
            color: AppColors.mutedText,
            fontSize: 14.6,
            fontWeight: const FontWeight(400),
          ),
        ),
      ),
    );
  }
}
