import 'package:chat_app/core/shared/routes/app_routes.dart';
import 'package:chat_app/core/shared/widget/common/app_bar_icon_widget.dart';
import 'package:chat_app/core/shared/widget/common/custom_button_widget.dart';
import 'package:chat_app/core/shared/widget/common/custom_text_widget.dart';
import 'package:chat_app/core/shared/widget/auth/text_rich_widget.dart';
import 'package:chat_app/core/utils/app_colors.dart';
import 'package:chat_app/core/utils/app_images.dart';
import 'package:material_ui/material_ui.dart';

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
        leading: AppBarIconWidget(),
        actions: [
          Container(
            height: 24,
            width: 109,
            alignment: .center,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              borderRadius: .circular(100),
            ),
            child: CustomTextWidget(
              data: "Private & Fast",
              fontSize: 12,
              color: AppColors.success,
              fontWeight: .w500,
            ),
          ),
        ],
      ),
      body: Column(
        spacing: 20,
        mainAxisAlignment: .center,
        children: <Widget>[
          Image.asset(AppImages.welcomeImageScreen),
          CustomTextWidget(
            data: "Stay Connected, Stay Closer",
            fontSize: 28,
            fontWeight: .w900,
          ),
          CustomTextWidget(
            data: "Share everyday moments, crystal-clear voice notes, and private conversations with the friends and family who matter most.",
            fontSize: 15,
          ),
        ],
      ),
      bottomNavigationBar: Column(
        spacing: 14,
        mainAxisSize: .min,
        children: [
          CustomButtonWidget(
            onPressed: () {
              Navigator.pushNamed((context), AppRoutes.signInScreen);
              setState(() {});
            },
            data: "Get Started",
          ),

          TextRichWidget(
            colorisedText: "Log In",
            primaryText: "Already have an account? ",
            routeName: "",
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
