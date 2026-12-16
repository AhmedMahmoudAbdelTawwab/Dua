import 'package:chat_app/core/shared/widget/common/custom_text_widget.dart';
import 'package:chat_app/core/utils/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class DividerCustomWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      crossAxisAlignment: .center,
      children: <Widget>[
        Expanded(child: Divider(color: AppColors.outline)),
        CustomTextWidget(
          data: "OR CONTINUE WITH",
          fontSize: 12,
          fontWeight: .w500,
          color: Color(0xff5F5E5E),
        ),
        Expanded(child: Divider(color: AppColors.outline)),
      ],
    );
  }
}
