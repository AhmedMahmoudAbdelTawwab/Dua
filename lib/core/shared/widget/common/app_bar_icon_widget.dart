import 'package:chat_app/core/shared/widget/common/custom_text_widget.dart';
import 'package:chat_app/core/utils/app_icons.dart';
import 'package:flutter/widgets.dart';

class AppBarIconWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      spacing: 8,
      children: [
        Image.asset(AppIcons.duaIcon),
        CustomTextWidget(data: "Dua", fontSize: 20, fontWeight: .w700),
      ],
    );
  }
}
