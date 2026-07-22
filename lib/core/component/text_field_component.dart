import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weather/core/utils/app_colors.dart';

// ignore: must_be_immutable
class TextFieldComponent extends StatefulWidget {
  TextFieldComponent({
    super.key,
    this.controller,
    this.validator,
    this.borderColor,
    this.onChange,
    this.onSubmit,
    this.onPress,
    this.inputFormatters = const [],
    this.suffixIcon,
    this.keyboardType,
    this.textStyle,
    this.focusNode,
    this.onTapWhileTextFieldIsEnabled,
    this.hintTextStyle,
    this.prefixIcon,
    this.fillColor,
    this.maxlines,
    this.maxLength,
    this.isReadOnly = false,
    this.textAlign = TextAlign.start,
    this.label = '',
    required this.hint,
    this.onChanged,
    this.errorText,
    this.textInputAction,
  }) {
    fillColor ?? const Color(0xffF8F8F8);
    textStyle ?? TextStyle(color: AppColors.blackColor);
    hintTextStyle ?? TextStyle(color: AppColors.textDarkGreyColor);
  }

  late String? label;
  late TextEditingController? controller;
  late String? Function(String? value)? validator;
  late Function(String? value)? onSubmit;
  late Function(String? value)? onChange;
  late Function? onTapWhileTextFieldIsEnabled;
  late Function? onPress;
  late Widget? suffixIcon, prefixIcon;
  late FocusNode? focusNode;
  late TextStyle? textStyle, hintTextStyle;
  late TextInputType? keyboardType;
  late Color? fillColor;
  final bool isReadOnly;
  final String hint;
  final int? maxlines, maxLength;
  final TextAlign textAlign;
  Color? borderColor;
  final Function(String?)? onChanged;
  final String? errorText;
  final List<TextInputFormatter> inputFormatters;
  final TextInputAction? textInputAction;

  @override
  State<TextFieldComponent> createState() => _TextFieldComponentState();
}

class _TextFieldComponentState extends State<TextFieldComponent> {
  @override
  void initState() {
    super.initState();
    if (widget.isReadOnly) {
      widget.fillColor = const Color(0xffF4F4F4);
      widget.borderColor = const Color(0xffF4F4F4);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.onPress != null) {
          widget.onPress!();
        }
      },
      child: TextFormField(
        readOnly: widget.isReadOnly,
        inputFormatters: widget.inputFormatters,
        focusNode: widget.focusNode,
        textAlign: widget.textAlign,
        keyboardType: widget.keyboardType ?? TextInputType.text,
        textInputAction: widget.textInputAction,
        maxLines: widget.maxlines ?? 1,
        maxLength: widget.maxLength,
        controller: widget.controller,
        validator: widget.validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onTap: () {
          if (widget.onTapWhileTextFieldIsEnabled != null) {
            widget.onTapWhileTextFieldIsEnabled!();
          }
        },
        onFieldSubmitted: (value) {
          if (widget.onSubmit != null) {
            widget.onSubmit!(value);
          }
        },
        onChanged: widget.onChanged ??
            (value) {
              if (widget.onChange != null) {
                widget.onChange!(value);
              }
            },
        style: widget.isReadOnly
            ? Theme.of(context).textTheme.labelSmall!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                )
            : widget.textStyle,
        decoration: InputDecoration(
          label: widget.label != null && widget.label!.isNotEmpty
              ? Text(widget.label!)
              : null,
          enabled: widget.onPress == null,
          suffixIcon: widget.suffixIcon,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: widget.borderColor ?? AppColors.bgGray,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: widget.borderColor ?? AppColors.bgGray,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: widget.borderColor ?? AppColors.mainColor,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: widget.borderColor ?? AppColors.bgGray,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.red.shade700),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.red.shade700),
          ),
          prefixIcon: widget.prefixIcon,
          filled: true,
          fillColor: widget.fillColor ?? AppColors.whiteColor,
          hintText: widget.hint,
          errorText: widget.errorText,
          hintStyle: widget.hintTextStyle ??
              const TextStyle(fontWeight: FontWeight.w300, fontSize: 15),
        ),
      ),
    );
  }
}
