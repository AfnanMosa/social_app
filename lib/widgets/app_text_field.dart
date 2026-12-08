import 'package:flutter/material.dart';
import '../constants.dart';

/// حقل إدخال مشترك بين شاشتي Login و Sign Up (حسب التصميم).
/// - [icon] الأيقونة اللي بتظهر على اليسار.
/// - [isPassword] لو true بيظهر زر العين لإظهار/إخفاء كلمة المرور.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.validator,
    this.keyboardType,
    this.isPassword = false,
    this.obscureText = false,
    this.onToggleVisibility,
    this.fillColor = Colors.white,
  });

  final TextEditingController controller;
  final String hint;
  final Widget icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool isPassword;
  final bool obscureText;
  final VoidCallback? onToggleVisibility;
  final Color fillColor;

  OutlineInputBorder _border(Color color, [double width = 0]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: width == 0
          ? BorderSide.none
          : BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final iconBox = SizedBox(width: 23, height: 23, child: icon);

    final Widget suffix = isPassword
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                onPressed: onToggleVisibility,
                icon: Icon(
                  obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 20,
                  color: AppColors.maroon,
                ),
              ),
              iconBox,
              const SizedBox(width: 13),
            ],
          )
        : Padding(
            padding: const EdgeInsetsDirectional.only(start: 8, end: 13),
            child: iconBox,
          );

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      cursorColor: AppColors.maroon,
      style: const TextStyle(
        color: AppColors.maroon,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.2,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: AppColors.maroon,
          fontSize: 14,
          fontWeight: FontWeight.w700,
          height: 1.2,
        ),
        filled: true,
        fillColor: fillColor,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        suffixIcon: suffix,
        suffixIconConstraints: const BoxConstraints(),
        errorStyle: TextStyle(fontSize: 11, color: Colors.red.shade800),
        border: _border(Colors.transparent),
        enabledBorder: _border(Colors.transparent),
        focusedBorder: _border(AppColors.maroon, 1.2),
        errorBorder: _border(Colors.red.shade700, 1),
        focusedErrorBorder: _border(Colors.red.shade700, 1.2),
      ),
    );
  }
}
