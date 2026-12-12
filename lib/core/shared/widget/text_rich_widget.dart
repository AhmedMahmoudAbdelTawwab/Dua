import 'package:chat_app/core/utils/app_colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class TextRichWidget extends StatelessWidget {
  const TextRichWidget({
    super.key,
    required this.routeName,
    required this.colorisedText,
    required this.primaryText,
  });
  final String routeName;
  final String primaryText;
  final String colorisedText;
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: primaryText,
        style: TextStyle(fontSize: 16, color: Color(0xff5F5E5E)),
        children: [
          TextSpan(
            text: colorisedText,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.success.color,
              fontWeight: .w700,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.pushNamed(context, routeName);
              },
          ),
        ],
      ),
    );
  }
}
