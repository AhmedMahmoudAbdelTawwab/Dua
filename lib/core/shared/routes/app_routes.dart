import 'package:chat_app/features/auth/log_in/presentation/view/screens/log_in_screen.dart';
import 'package:chat_app/features/auth/sign_up/presentation/view/screens/sign_in_screen.dart';
import 'package:chat_app/features/auth/sign_up/presentation/view/screens/welcome_screen.dart';
import 'package:flutter/widgets.dart';

class AppRoutes {
  static const String welcomeScreen = "WelcomeScreen";
  static const String signInScreen = "SignInScreen";
  static const String logInScreen = "LogInScreen";
  static Map<String, Widget Function(BuildContext context)> routes = {
    welcomeScreen: (context) => WelcomeScreen(),
    signInScreen: (context) => SignInScreen(),
    logInScreen: (context) => LogInScreen(),
  };
}
