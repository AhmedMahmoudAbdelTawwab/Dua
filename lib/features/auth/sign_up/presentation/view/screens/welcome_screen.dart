import 'package:chat_app/core/shared/widget/custom_button_widget.dart';
import 'package:chat_app/core/shared/widget/custom_text_widget.dart';
import 'package:chat_app/core/shared/widget/text_rich_widget.dart';
import 'package:chat_app/core/utils/app_colors.dart';
import 'package:chat_app/core/utils/app_icons.dart';
import 'package:chat_app/core/utils/app_images.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Row(
          mainAxisAlignment: .spaceBetween,
          spacing: 8,
          children: [
            Image.asset(AppIcons.duaIcon),
            CustomTextWidget(data: "Dua", fontSize: 26, fontWeight: .w700),
          ],
        ),
        actions: [
          Container(
            height: 24,
            width: 109,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer.color,
              borderRadius: .circular(100),
            ),
            child: CustomTextWidget(
              data: "Private & Fast",
              fontSize: 16,
              color: AppColors.success.color,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Image.asset(AppImages.welcomeImageScreen),
          CustomTextWidget(
            data: "Stay Connected, Stay Closer",
            fontSize: 24,
            fontWeight: .w900,
          ),
          CustomTextWidget(
            data: "Share everyday moments, crystal-clear voice notes, and private conversations with the friends and family who matter most.",
            fontSize: 22,
          ),
          CustomButtonWidget(data: "Get Started", onPressed: () {}),
        ],
      ),
      bottomNavigationBar: TextRichWidget(
        routeName: "",
        colorisedText: "Log In",
        primaryText: "Already have an account? ",
      ),
    );
  }
}
