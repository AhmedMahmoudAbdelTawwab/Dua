import 'package:chat_app/core/shared/widget/common/custom_text_widget.dart';
import 'package:chat_app/core/utils/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class TextFormFiledCustomWidget extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hintText;
  final String? prefixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;

  const TextFormFiledCustomWidget({
    super.key,
    required this.controller,
    required this.label,
    this.hintText,
    this.prefixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.textInputAction,
  });

  @override
  State<TextFormFiledCustomWidget> createState() =>
      _TextFormFiledCustomWidgetState();
}

class _TextFormFiledCustomWidgetState extends State<TextFormFiledCustomWidget> {
  static const Color surfaceColor = AppColors.surface;
  static const Color surfaceCardColor = AppColors.lightGray;
  static const Color outlineColor = AppColors.outline;
  static const Color freshGreenColor = AppColors.freshGreen;
  static const Color errorColor = AppColors.error;
  static const Color onSurfaceColor = AppColors.inkBlack;
  late FocusNode _focusNode;
  bool _isFocused = false;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextWidget(data: widget.label, fontSize: 14, fontWeight: .w800),

        const SizedBox(height: 4),
        TextFormField(
          textInputAction: widget.textInputAction,
          controller: widget.controller,
          focusNode: _focusNode,
          obscureText: widget.obscureText ? _obscure : false,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          style: const TextStyle(fontSize: 15, color: onSurfaceColor),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: const TextStyle(color: Color(0xFF5F5E5E)),
            filled: true,
            fillColor: _isFocused ? surfaceColor : surfaceCardColor,
            prefixIcon: widget.prefixIcon != null
                ? Image.asset(
                    widget.prefixIcon!,
                    color: const Color(0xFF5F5E5E),
                    height: 16,
                    width: 16,
                  )
                : SizedBox.shrink(),
            suffixIcon: widget.obscureText
                ? IconButton(
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: const Color(0xFF5F5E5E),
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  )
                : null,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: outlineColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: outlineColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: freshGreenColor, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: errorColor),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: errorColor, width: 1.5),
            ),
            errorStyle: const TextStyle(color: errorColor, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
