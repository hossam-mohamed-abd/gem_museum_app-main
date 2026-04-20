import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class CustomTextField extends StatelessWidget {
  final String hint;

  final FocusNode? focusNode;
  final FocusNode? nextFocus;

  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;

  final bool obscureText;

  final Widget? suffixIcon;

  final String? Function(String?)? validator;

  final VoidCallback? onSubmit;

  final bool autocorrect;
  final bool enableSuggestions;
  final TextCapitalization textCapitalization;

  final TextEditingController? controller;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.hint,
    this.focusNode,
    this.nextFocus,
    this.textInputAction,
    this.keyboardType,
    this.validator,
    this.obscureText = false,
    this.suffixIcon,
    this.onSubmit,
    this.autocorrect = false,
    this.enableSuggestions = false,
    this.textCapitalization = TextCapitalization.none,
    this.controller,
    this.errorText,
    this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      textCapitalization: textCapitalization,

      cursorColor: AppTheme.gold,
      style: const TextStyle(color: Colors.white),

      onFieldSubmitted: (_) {
        if (nextFocus != null) {
          FocusScope.of(context).requestFocus(nextFocus);
        } else {
          onSubmit?.call();
        }
      },

      decoration: InputDecoration(
        hintText: hint,
        errorText: errorText,

        errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 12),

        hintStyle: const TextStyle(color: Colors.white70),

        filled: true,

        fillColor: Colors.white.withAlpha((0.08 * 255).toInt()),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppTheme.gold.withAlpha((0.4 * 255).toInt()),
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.gold, width: 1.5),
        ),

        suffixIcon: suffixIcon,
      ),
    );
  }
}
