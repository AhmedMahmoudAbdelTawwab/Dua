import 'package:chat_app/core/service_locator/service_locator.dart';
import 'package:chat_app/core/shared/routes/app_routes.dart';
import 'package:chat_app/core/utils/app_colors.dart';
import 'package:chat_app/features/auth/log_in/presentation/view/screens/log_in_screen.dart';
import 'package:chat_app/features/auth/sign_up/presentation/view/screens/sign_in_screen.dart';
import 'package:chat_app/features/auth/sign_up/presentation/view/screens/welcome_screen.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  configureDependencies();
  runApp(Dua());
}

class Dua extends StatelessWidget {
  const Dua({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.surface,
        appBarTheme: AppBarTheme(backgroundColor: Colors.transparent),
      ),

      routes: AppRoutes.routes,
      home: SignInScreen(),
    );
  }
}
