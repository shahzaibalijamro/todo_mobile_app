import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/constants/vectors.dart';
import 'package:ticked/controllers/auth_controller.dart';

import 'dart:math' as math;

import 'package:ticked/widgets/text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final AuthController controller = Get.find<AuthController>();
  final fullNameController = TextEditingController(text: "Shahzaib Ali");
  final emailController = TextEditingController(text: "shahzaib@gmail.com");
  final emailFocusNode = FocusNode();
  final fullNameFocusNode = FocusNode();
  final passwordController = TextEditingController(text: "12345");
  final passwordFocusNode = FocusNode();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    fullNameFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: controller.goToLogin,
          icon: const Icon(
            PhosphorIconsBold.caretLeft,
            size: 19,
            color: AppColors.lightNavyText,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 20,
              ),
              Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.paleLavender,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      width: 73,
                      height: 74,
                      child: Center(
                        child: Image.asset(
                          AppVectors.tick,
                          color: AppColors.primaryPurple,
                          width: 40,
                          height: 31,
                        ),
                      ),
                    ),
                    Positioned(
                      top: -13,
                      left: -12,
                      child: Center(
                        child: Image.asset(
                          AppVectors.twoPills,
                          height: 20,
                          width: 25,
                          color: AppColors.primaryPurple,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 21.5,
              ),
              Text(
                "Create account",
                style: GoogleFonts.figtree(
                  color: AppColors.darkNavyText,
                  fontWeight: FontWeight.w800,
                  fontSize: 34,
                  height: 1.1,
                ),
              ),
              Text(
                "A fresh start for your daily tasks.",
                style: GoogleFonts.figtree(
                  color: AppColors.lightText,
                  fontWeight: FontWeight.w400,
                  fontSize: 20,
                  height: 1.2,
                ),
              ),
              const SizedBox(
                height: 26,
              ),
              Text(
                "Full name",
                style: GoogleFonts.figtree(
                  color: AppColors.darkNavyText,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,

                  height: 1.2,
                ),
              ),
              const SizedBox(
                height: 5.5,
              ),
              CustomTextField(
                inputAction: InputAction.next,
                focusNode: fullNameFocusNode,
                prefixIcon: PhosphorIconsBold.user,
                controller: fullNameController,
                hint: "Enter your name",
                autoFocused: false,
                minLines: 1,
                maxLines: 1,
              ),
              const SizedBox(
                height: 17.5,
              ),
              Text(
                "Email address",
                style: GoogleFonts.figtree(
                  color: AppColors.darkNavyText,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,

                  height: 1.2,
                ),
              ),
              const SizedBox(
                height: 5.5,
              ),
              CustomTextField(
                inputAction: InputAction.next,
                focusNode: emailFocusNode,
                prefixIcon: Icons.email_outlined,
                controller: emailController,
                hint: "Enter your email",
                autoFocused: false,
                minLines: 1,
                maxLines: 1,
              ),
              const SizedBox(
                height: 17.5,
              ),
              Text(
                "Password",
                style: GoogleFonts.figtree(
                  color: AppColors.darkNavyText,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  height: 1.2,
                ),
              ),
              const SizedBox(
                height: 5.5,
              ),
              CustomTextField(
                focusNode: passwordFocusNode,
                prefixIcon: Icons.lock_outline_rounded,
                controller: passwordController,
                hint: "Enter your password",
                autoFocused: false,
                minLines: 1,
                isPassword: true,
                maxLines: 1,
              ),
              Obx(() {
                final errorMsg = controller.errorMsg.value;
                return Column(
                  children: [
                    const SizedBox(
                      height: 5.5,
                    ),
                    Text(
                      errorMsg != null
                          ? controller.errorMsg.value!
                          : 'Use at least 8 characters',
                      style: TextStyle(
                        color: errorMsg != null
                            ? Colors.red
                            : AppColors.mutedText,
                      ),
                    ),
                  ],
                );
              }),
              const SizedBox(
                height: 17.01,
              ),
              InkWell(
                onTap: () => controller.signUp(
                  email: emailController.text,
                  password: passwordController.text,
                  fullName: fullNameController.text,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.primaryPurple,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      'Create account',
                      style: GoogleFonts.figtree(
                        color: AppColors.whiteCards,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20.51,
              ),
              Row(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: GoogleFonts.figtree(
                      color: AppColors.mutedText,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                  InkWell(
                    onTap: controller.goToLogin,
                    child: Text(
                      "Log in",
                      style: GoogleFonts.figtree(
                        color: AppColors.textPurple,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
