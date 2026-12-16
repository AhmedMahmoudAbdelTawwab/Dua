import 'package:chat_app/core/constant/validator_app.dart';
import 'package:chat_app/core/shared/routes/app_routes.dart';
import 'package:chat_app/core/shared/widget/auth/social_sign_button.dart';
import 'package:chat_app/core/shared/widget/auth/text_rich_widget.dart';
import 'package:chat_app/core/shared/widget/common/app_bar_icon_widget.dart';
import 'package:chat_app/core/shared/widget/common/custom_button_widget.dart';
import 'package:chat_app/core/shared/widget/common/custom_text_widget.dart';
import 'package:chat_app/core/shared/widget/auth/divider_custom_widget.dart';
import 'package:chat_app/core/shared/widget/common/text_form_filed_custom_widget.dart';
import 'package:chat_app/core/utils/app_icons.dart';
import 'package:material_ui/material_ui.dart';

class LogInScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final _emailContoller = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  void dispose() {
    _emailContoller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppBarIconWidget(), centerTitle: true),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: .start,
            mainAxisAlignment: .center,
            spacing: 24,
            children: [
              Column(
                crossAxisAlignment: .start,
                children: [
                  CustomTextWidget(
                    data: "Welcome back",
                    fontSize: 28,
                    fontWeight: .w900,
                  ),
                  CustomTextWidget(
                    data: "Sign in to continue your conversations on Dua.",
                    fontSize: 15,
                  ),
                ],
              ),
              Column(
                spacing: 16,
                children: [
                  TextFormFiledCustomWidget(
                    controller: _emailContoller,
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
                    prefixIcon: AppIcons.emailIcon,
                    keyboardType: .emailAddress,
                    textInputAction: .done,
                    validator: ValidatorApp.validatePassword,
                  ),
                ],
              ),
              Column(
                spacing: 24,
                children: [
                  CustomButtonWidget(onPressed: () {}, data: "Login"),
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
      bottomNavigationBar: Container(
        alignment: .topCenter,
        height: 60,
        child: TextRichWidget(
          routeName: AppRoutes.signInScreen,
          colorisedText: "Create an account",
          primaryText: "New to Dua?",
        ),
      ),
    );
  }
}
