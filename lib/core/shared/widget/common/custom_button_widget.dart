import 'package:chat_app/core/shared/widget/common/custom_text_widget.dart';
import 'package:chat_app/core/utils/app_colors.dart';

import 'package:material_ui/material_ui.dart';

// ignore: must_be_immutable
class CustomButtonWidget extends StatelessWidget {
  CustomButtonWidget({
    super.key,
    required this.onPressed,
    required this.data,
    this.showIcon,
  });
  String data;
  bool? showIcon;
  void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      enableFeedback: false,
      focusColor: Colors.transparent,
      splashColor: Colors.transparent,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      child: Container(
        height: 56,
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisAlignment: .center,
          spacing: 5,
          children: [
            CustomTextWidget(
              data: data,
              fontSize: 16,
              color: AppColors.surface,
              fontWeight: .w700,
            ),
            showIcon != null
                ? Icon(
                    Icons.arrow_circle_right_outlined,
                    color: AppColors.surface,
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
