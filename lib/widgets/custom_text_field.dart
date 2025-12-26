import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../common/app_colors.dart';
import '../common/app_text_styles.dart';
import '../common/custom_functions.dart';

class CustomTextField extends StatefulWidget {
  String? prefixIcon;
  String suffixIcon;
  Color suffixIconColor;
  double suffixIconScale;
  String hintText;
  TextEditingController controller;
  bool obscureText;
  VoidCallback? onchange;
  Function? onChanged;
  TextInputType? keyboardType;
  FormFieldValidator<String>? validator;
  FocusNode? focusNode;
  Function? onFieldSubmitted;
  List<TextInputFormatter>? inputFormatters;
  TextCapitalization? textCapitalization;
  double? radius;
  int? maxLines;
  bool? enable;

  CustomTextField({
    super.key,
    this.keyboardType,
    this.prefixIcon,
    required this.suffixIcon,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.onchange,
    this.onChanged,
    this.suffixIconColor = Colors.black38,
    this.suffixIconScale = 5.4,
    this.validator,
    this.focusNode,
    this.onFieldSubmitted,
    this.inputFormatters,
    this.textCapitalization,
    this.radius,
    this.maxLines,
    this.enable = true,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TextFormField(
          textCapitalization:
              widget.textCapitalization ?? TextCapitalization.none,
          keyboardType: widget.keyboardType,
          // auto move to the next text field
          textInputAction: TextInputAction.next,
          focusNode: widget.focusNode,
          onFieldSubmitted: (value) {
            if (widget.onFieldSubmitted != null) {
              widget.onFieldSubmitted!();
            }
          },
          onTapOutside: (value) {
            CustomFunctions.instance.unFocusField();
          },
          maxLines: widget.maxLines ?? 1,
          inputFormatters: widget.inputFormatters,
          obscureText: widget.obscureText,
          controller: widget.controller,
          onChanged: widget.onChanged != null
              ? (value) => widget.onChanged!(value)
              : null,
          cursorColor: AppColors.instance.cursorColor,
          style: AppTextStyles.instance.w500S15(
            color: AppColors.instance.blackColor,
          ),
          validator: widget.validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            fillColor: AppColors.instance.textFieldColor,
            filled: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 20,
            ),
            hintText: widget.hintText,
            hintStyle: AppTextStyles.instance.w500S15(
              color: AppColors.instance.fieldHintColor,
            ),
            prefixIcon: widget.prefixIcon == null
                ? null
                : Container(
                    padding: EdgeInsets.symmetric(horizontal: 2),
                    margin: EdgeInsets.only(
                      right: 10,
                      left: 20,
                    ),
                    width: 25,
                    child: Image.asset(
                      widget.prefixIcon!,
                      color: AppColors.instance.primaryColor,
                      fit: BoxFit.fitWidth,
                    ),
                  ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent, width: 1.4),
              borderRadius: BorderRadius.circular(widget.radius ?? 100),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.radius ?? 100),
              borderSide: BorderSide(color: Colors.transparent, width: 1.4),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.radius ?? 100),
              borderSide: BorderSide(color: Colors.transparent, width: 1.4),
            ),
            suffixIcon: widget.suffixIcon == ""
                ? null
                : GestureDetector(
                    onTap: widget.onchange ?? () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 2),
                      margin: EdgeInsets.only(right: 20, left: 10),
                      width: 30,
                      child: Image.asset(
                        widget.suffixIcon,
                        scale: widget.suffixIconScale,
                        color: widget.suffixIconColor,
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                  ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: double.infinity,
              height: 55,
              color: (widget.enable ?? true) ? null : Colors.transparent,
            ),
          ],
        ),
      ],
    );
  }
}

extension StringExt on String {
  String? get nullIfEmpty => isEmpty ? null : this;
}
