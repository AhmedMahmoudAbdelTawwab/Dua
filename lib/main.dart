import 'package:chat_app/core/utils/app_colors.dart';
import 'package:chat_app/features/auth/sign_up/presentation/view/screens/welcome_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const Dua());
}

class Dua extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: AppColors.surface.color),
      home: WelcomeScreen(),
    );
  }
}
