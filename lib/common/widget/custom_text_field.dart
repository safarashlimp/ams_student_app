import 'package:ams_student_app/common/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hintTexts;
  final Icon hintIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onSaved;
  final double? borderRadius;
  final Color? borderColor;
  final Color? fillColor;
  final Color? textColor;
  final IconButton ? visibleIcon;

  final ValueChanged<String>? onChanged;
  final int maxLines;
  final int? maxLength;

  final EdgeInsetsGeometry? contentPadding;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintIcon,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
    this.onSaved,
    this.borderRadius,
    this.borderColor,
    this.fillColor,
    this.textColor,
    this.visibleIcon,
    required this.hintTexts,
    this.onChanged,
    this.maxLines = 1,
    this.maxLength,
    this.contentPadding,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            color: AppColor.white,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: TextFormField(
            controller: widget.controller,
            keyboardType: widget.keyboardType,
            obscureText: widget.obscureText,
            validator: widget.validator,
            onSaved: widget.onSaved,
            onChanged: widget.onChanged,
            maxLines: widget.maxLines,
            maxLength: widget.maxLength,

            style: TextStyle(fontSize: 14.sp, color: Colors.black),
            decoration: InputDecoration(
              filled: true,
              fillColor: widget.fillColor ?? AppColor.grey,
              prefixIcon: widget.hintIcon,
              prefixIconColor: AppColor.grey2,
              suffixIcon: widget.visibleIcon,
              hintText: widget.hintTexts,
              hintStyle: TextStyle(color: AppColor.grey2, fontSize: 14, fontWeight: FontWeight.w400),
              contentPadding:
                  widget.contentPadding ??
                  EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.h),

              border: _border(),
              enabledBorder: _border(),
              focusedBorder: _border(width: 1.5),
              errorBorder: _border(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border({Color? color, double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 12.r),
      borderSide: BorderSide(color: color ?? AppColor.grey2, width: width),
    );
  }
}
