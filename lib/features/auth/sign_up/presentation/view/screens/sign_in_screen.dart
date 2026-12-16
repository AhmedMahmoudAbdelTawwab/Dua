import 'package:chat_app/core/constant/validator_app.dart';
import 'package:chat_app/core/shared/routes/app_routes.dart';
import 'package:chat_app/core/shared/widget/auth/divider_custom_widget.dart';
import 'package:chat_app/core/shared/widget/auth/social_sign_button.dart';
import 'package:chat_app/core/shared/widget/auth/text_rich_widget.dart';
import 'package:chat_app/core/shared/widget/common/app_bar_icon_widget.dart';
import 'package:chat_app/core/shared/widget/common/custom_button_widget.dart';
import 'package:chat_app/core/shared/widget/common/custom_text_widget.dart';
import 'package:chat_app/core/shared/widget/common/text_form_filed_custom_widget.dart';
import 'package:chat_app/core/utils/app_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class SignInScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ConfirmPasswordController = TextEditingController();
  final _signInFormKey = GlobalKey<FormState>();

  void dispose() {
    _passwordController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _ConfirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppBarIconWidget(), centerTitle: true),
      body: SafeArea(
        child: Form(
          key: _signInFormKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              spacing: 16,
              crossAxisAlignment: .start,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    CustomTextWidget(
                      data: "Create your account",
                      fontSize: 28,
                      fontWeight: .w900,
                    ),
                    CustomTextWidget(
                      data: "Join Dua and start chatting with your circle.",
                      fontSize: 15,
                    ),
                  ],
                ),
                Column(
                  spacing: 16,
                  children: [
                    TextFormFiledCustomWidget(
                      controller: _nameController,
                      label: "Name",
                      hintText: "Ahmed Mahmoud",
                      keyboardType: .name,
                      textInputAction: .next,
                      validator: ValidatorApp.validateName,
                    ),
                    TextFormFiledCustomWidget(
                      controller: _emailController,
                      label: "Email",
                      hintText: "ahmed.mahmoud@dua.app",
                      prefixIcon: AppIcons.emailIcon,
                      keyboardType: .emailAddress,
                      textInputAction: .next,
                      validator: ValidatorApp.validateEmail,
                    ),

                    TextFormFiledCustomWidget(
                      controller: _passwordController,
                      label: "Password",
                      hintText: "..................",
                      prefixIcon: AppIcons.passwordIcon,
                      keyboardType: .visiblePassword,
                      textInputAction: .next,
                      validator: ValidatorApp.validatePassword,
                    ),
                    TextFormFiledCustomWidget(
                      controller: _ConfirmPasswordController,
                      label: "Confirm Password",
                      hintText: "..................",
                      prefixIcon: AppIcons.reconfirmPasswordIcon,
                      keyboardType: .visiblePassword,
                      textInputAction: .done,
                      validator: (value) =>
                          ValidatorApp.validateConfirmPassword(
                            value,
                            _passwordController.text,
                          ),
                    ),
                  ],
                ),
                Column(
                  spacing: 16,
                  children: [
                    CustomButtonWidget(
                      onPressed: () {},
                      data: "Create Account",
                    ),
                    DividerCustomWidget(),
                    Row(
                      spacing: 12,
                      children: <Widget>[
                        Expanded(
                          child: SocialSignInButton(
                            imagePath: AppIcons.googleIcon,
                            label: "Google",
                            onPressed: () {},
                          ),
                        ),
                        Expanded(
                          child: SocialSignInButton(
                            imagePath: AppIcons.facebookIcon,
                            label: "Facebook",
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        alignment: .topCenter,
        height: 60,
        child: TextRichWidget(
          routeName: AppRoutes.logInScreen,
          colorisedText: "Log In",
          primaryText: "Already have an account?",
        ),
      ),
    );
  }
}
