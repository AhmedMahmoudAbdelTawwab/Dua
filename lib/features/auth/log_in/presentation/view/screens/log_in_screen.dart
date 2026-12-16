import 'package:material_ui/material_ui.dart';

class LogInScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(children: []),
      ),
    );
  }
}
