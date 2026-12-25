import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';
import 'package:flutter/services.dart';

class GTTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final TextInputType? keyboardType;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final Color? fillColor;
  final double borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final String? Function(String?)? validator;
  final bool obscureText;
  final int maxLength;
  final int maxLines;
  final bool prefixIconVisible;
  final Widget? prefixIcon;
  final bool suffixIconVisible;
  final Widget? suffixIcon;
  final bool readOnly;
  final void Function(String)? onChanged;
  final bool showDecoration;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;

  const GTTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType = TextInputType.name,
    this.textStyle = const TextStyle(
      fontSize: GTSize.fontSize14,
      fontWeight: FontWeight.w400,
      color: GTColor.black,
    ),
    this.hintStyle = const TextStyle(
      fontSize: GTSize.fontSize14,
      fontWeight: FontWeight.w400,
      color: Color(0x6317273F),
    ),
    this.fillColor = GTColor.textFieldBack,
    this.borderRadius = GTSize.padding14,
    this.contentPadding = const EdgeInsets.symmetric(
      vertical: GTSize.padding14,
      horizontal: GTSize.padding10,
    ),
    required this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.maxLength = 60,
    this.maxLines = 1,
    this.prefixIconVisible = false,
    this.suffixIconVisible = false,
    this.onChanged,
    this.readOnly = false,
    this.showDecoration = true,
    this.textCapitalization = TextCapitalization.sentences,
    this.inputFormatters,

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      inputFormatters: inputFormatters,
      style: textStyle,
      obscureText: obscureText,
      onChanged: onChanged,
      maxLength: maxLength,
      maxLines: maxLines,
      readOnly: readOnly,
      enableInteractiveSelection: !readOnly,
      showCursor: !readOnly,

      decoration: InputDecoration(
        filled: true,
        fillColor: fillColor,
        hintText: hintText,
        hintStyle: hintStyle,
        counterText: '',
        contentPadding: contentPadding,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide:  BorderSide(color: showDecoration
              ? GTColor.white:GTColor.transparent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide:  BorderSide(color: showDecoration
              ? GTColor.grey:GTColor.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide:  BorderSide(color: showDecoration
              ? GTColor.primary:GTColor.transparent),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide:  BorderSide(color: showDecoration
              ? GTColor.error:GTColor.transparent),
        ),
        prefixIcon: prefixIconVisible ? prefixIcon : null,
        suffixIcon: suffixIconVisible ? suffixIcon : null,
      ),
      validator: validator,
    );
  }
}
