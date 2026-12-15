import 'package:chat_app/features/auth/sign_up/presentation/view/screens/sign_in_screen.dart';
import 'package:chat_app/features/auth/sign_up/presentation/view/screens/welcome_screen.dart';
import 'package:flutter/widgets.dart';

class AppRoutes {
  static String welcomeScreen = "WelcomeScreen";
  static String signInScreen = "SignInScreen";
  static Map<String, Widget Function(BuildContext context)> routes = {
    welcomeScreen: (context) => WelcomeScreen(),
    signInScreen: (context) => SignInScreen(),
  };
}
