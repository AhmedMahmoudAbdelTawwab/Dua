import 'package:chat_app/core/utils/app_colors.dart';
import 'package:chat_app/features/auth/sign_up/presentation/view/screens/welcome_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(Dua());
}

class Dua extends StatelessWidget {
  const Dua({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: AppColors.surface.color),
      home: WelcomeScreen(),
    );
  }
}
