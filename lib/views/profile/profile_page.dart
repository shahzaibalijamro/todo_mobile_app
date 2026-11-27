import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ticked/constants/colors.dart';
import 'package:ticked/controllers/auth_controller.dart';
import 'package:ticked/utils/date_time_utils.dart';
import 'package:ticked/widgets/app_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticked/widgets/custom_toggle.dart';

class ProfileScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthController controller = Get.find<AuthController>();
  TextEditingController emailController = TextEditingController();
  bool remindMe = true;

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const MyAppBar(),
          const SizedBox(height: 10),
          Column(
            children: [
              Container(
                // padding: const EdgeInsets.symmetric(horizontal: 20),
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: AppColors.paleLavender,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Center(
                  child: Icon(
                    Icons.person,
                    size: 120,
                    color: AppColors.primaryPurple,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Obx(() {
                final name = controller.user.value!.name;
                return Text(
                  name,
                  style: GoogleFonts.googleSansFlex(
                    fontSize: 30,
                    fontWeight: const FontWeight(800),
                    color: AppColors.darkNavyText,
                  ),
                );
              }),
              Obx(() {
                final email = controller.user.value!.email;
                return Text(
                  email,
                  style: GoogleFonts.googleSansFlex(
                    fontSize: 22,
                    fontWeight: const FontWeight(500),
                    color: AppColors.mutedText,
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 5),
            child: Text(
              "Account",
              style: GoogleFonts.googleSansFlex(
                fontSize: 20,
                fontWeight: const FontWeight(600),
                color: AppColors.darkNavyText,
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            decoration: BoxDecoration(
              color: AppColors.whiteCards,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              spacing: 20,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 25,
                      color: AppColors.mutedText,
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Name",
                          style: GoogleFonts.googleSansFlex(
                            fontSize: 16,
                            fontWeight: const FontWeight(600),
                            color: AppColors.darkNavyText,
                          ),
                        ),
                        Text(
                          "Alex Morgan",
                          style: GoogleFonts.googleSansFlex(
                            fontSize: 16,
                            fontWeight: const FontWeight(500),
                            color: AppColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.edit_outlined,
                      size: 25,
                      color: AppColors.mutedText,
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.email_outlined,
                      size: 25,
                      color: AppColors.mutedText,
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Email",
                          style: GoogleFonts.googleSansFlex(
                            fontSize: 16,
                            fontWeight: const FontWeight(600),
                            color: AppColors.darkNavyText,
                          ),
                        ),
                        Text(
                          "alex@gmail.com",
                          style: GoogleFonts.googleSansFlex(
                            fontSize: 16,
                            fontWeight: const FontWeight(500),
                            color: AppColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.edit_outlined,
                      size: 25,
                      color: AppColors.mutedText,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 5),
            child: Text(
              "Preference",
              style: GoogleFonts.googleSansFlex(
                fontSize: 20,
                fontWeight: const FontWeight(600),
                color: AppColors.darkNavyText,
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            decoration: BoxDecoration(
              color: AppColors.whiteCards,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              spacing: 20,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.notifications_outlined,
                      size: 25,
                      color: AppColors.mutedText,
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Task reminders",
                          style: GoogleFonts.googleSansFlex(
                            fontSize: 16,
                            fontWeight: const FontWeight(600),
                            color: AppColors.darkNavyText,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    CustomToggle(
                      value: remindMe,
                      onChanged: (value) {
                        setState(() {
                          remindMe = value;
                        });
                      },
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.schedule_outlined,
                      size: 25,
                      color: AppColors.mutedText,
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Default reminder time",
                          style: GoogleFonts.googleSansFlex(
                            fontSize: 16,
                            fontWeight: const FontWeight(600),
                            color: AppColors.darkNavyText,
                          ),
                        ),
                        Text(
                          formatDateTimeIntoTime(DateTime.now()),
                          style: GoogleFonts.googleSansFlex(
                            fontSize: 15,
                            fontWeight: const FontWeight(500),
                            color: AppColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 25,
                      color: AppColors.mutedText,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: TextButton.icon(
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFfefbfc),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: controller.logOut,
              label: Text(
                "Log out",
                style: GoogleFonts.googleSansFlex(color: Colors.red),
              ),
              icon: const Icon(Icons.logout_outlined, color: Colors.red),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
