import 'package:chat_app/core/utils/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SocialSignInButton extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onPressed;

  const SocialSignInButton({
    super.key,
    required this.imagePath,
    required this.label,
    required this.onPressed,
  });

  static const Color surfaceElevatedColor = Color(0xFFFFFFFF);
  static const Color outlineColor = AppColors.outline;
  static const Color onSurfaceElevatedColor = AppColors.inkBlack;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: surfaceElevatedColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: surfaceElevatedColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: outlineColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(imagePath, width: 18, height: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: onSurfaceElevatedColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
