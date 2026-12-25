import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTSearchComponent extends StatelessWidget {
  final TextEditingController? controller;

  final FormFieldValidator<String>? validator;

  final bool obSecure;

  final bool readonly;

  final VoidCallback? onTap;

  final VoidCallback? onEditingCompleted;

  final TextInputType keyboardType;

  final ValueChanged<String>? onChanged;

  final bool isMultiline;

  final bool autofocus;

  final bool enabled;

  final String? errorText;

  final String? label;
  final Color? fillColor;

  final String hintText;

  final Widget? suffix;

  final Widget prefix;

  final bool showBorderOnFocus;

  final bool? isPrefixicon;

  final EdgeInsets? contentPadding;

  final bool? isSuffixIconConstraints;

  final TextStyle? labelStyle;

  final TextStyle? hintStyle;

  final List<TextInputFormatter>? inputFormatter;
  final VoidCallback? clearSearch;


  const GTSearchComponent({
    super.key,
    this.inputFormatter,
    this.hintStyle = const TextStyle(
      color: GTColor.black,
      fontFamily: GTFont.fontMedium,
      fontSize: GTSize.fontSize13,
      fontWeight: FontWeight.w400,
    ),
    this.labelStyle = const TextStyle(
      color: GTColor.darkGrey,
      fontSize: GTSize.fontSize12,
      fontWeight: FontWeight.w400,
    ),
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obSecure = false,
    this.onTap,
    this.isMultiline = false,
    this.readonly = false,
    this.autofocus = false,
    this.errorText,
    this.label,
    this.suffix,
    this.fillColor=GTColor.pageBackground,
    this.prefix = const Icon(
      Icons.search_rounded,
      color:GTColor.darkGrey,
      size: GTSize.size20,
    ),
    this.enabled = true,
    this.onEditingCompleted,
    this.hintText = 'Search',
    this.showBorderOnFocus = false,
    this.onChanged,
    this.isPrefixicon = true,
    this.contentPadding,
    this.isSuffixIconConstraints = true,
    this.clearSearch,

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: GTColor.cursorColor,
      style: const TextStyle(
        fontFamily: GTFont.fontMedium,
        fontSize: GTSize.fontSize12,
        fontWeight: FontWeight.w400,
        color: GTColor.black,
      ),
      // TextStyle
      inputFormatters: inputFormatter,
      onChanged: onChanged,
      onEditingComplete: onEditingCompleted,
      autofocus: autofocus,
      onTapOutside: (event) {
        FocusScope.of(context);
        hideKeyBoardGlobally();
      },
      enabled: enabled,
      readOnly: readonly,
      keyboardType: keyboardType,
      controller: controller,
      decoration: InputDecoration(
        errorText: errorText,
        prefixIcon: isPrefixicon == true ? prefix : null,
        suffixIconConstraints:
            isSuffixIconConstraints == true
                ? const BoxConstraints(maxHeight: 30)
                : null,
        suffixIcon:GestureDetector(
          onTap: () {
            controller?.clear();
            clearSearch?.call();
            FocusManager.instance.primaryFocus?.unfocus();

          },
          child: Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: const Icon(
              Icons.close,
              color: GTColor.black,
              size: GTSize.size20,
            ),
          ),
        ),
        labelStyle: labelStyle,
        labelText: label,
        hintText: hintText,
        hintStyle: hintStyle,
        fillColor:fillColor,
        focusedBorder: const OutlineInputBorder().copyWith(
          borderRadius: BorderRadius.circular(GTSize.borderRadius15),
          borderSide: BorderSide(
            width: showBorderOnFocus ? 1 : 1,
            color: showBorderOnFocus ? Color(0x70676767) : Color(0x70676767),
          ),
        ),
        contentPadding:
            contentPadding ??
            const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
        prefixIconConstraints: const BoxConstraints(
          minHeight: GTSize.size32,
          minWidth: GTSize.size32,
        ),
      ),
      // BoxCons
      validator: validator,
    );
  }
}
