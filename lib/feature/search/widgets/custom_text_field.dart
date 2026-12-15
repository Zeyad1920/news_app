import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/core/styles/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final String? hintText;
  final TextInputType? keyboardType;
  final bool? obscureText;
  final Widget? suffixIcon;
  final double? width;
  final double? height;
  final double? radius;
  final bool? isPasswordField;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onSubmitted;

  const CustomTextField({


    super.key,
    this.onSubmitted,
    this.label,
    this.hintText,
    this.keyboardType,
    this.obscureText,
    this.suffixIcon,
    this.width,
    this.isPasswordField,
    this.height,
    this.radius,
    this.backgroundColor,
    this.controller,
     this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 331.w,
      height: height ?? 56.h,

      child: TextFormField(
        controller: controller,
        validator: validator,
        onFieldSubmitted: onSubmitted,
        autofocus: false,
                  cursorColor: AppColors.greyColors,

        
        decoration: InputDecoration(
          labelText: label,
          hintStyle: TextStyle(fontSize: 15.sp, color: Colors.grey),
          hintText: hintText,
          suffixIcon: suffixIcon,
          
          contentPadding: EdgeInsets.symmetric(
            vertical: 10.h,
            horizontal: 18.w,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius ?? 8.r),
            borderSide: BorderSide(
              color: const Color(0xff577CD9),
              width: 1.w,
              
            ),
            
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius ?? 8.r),
            borderSide: BorderSide(
              color: const Color(0xff577CD9),
              width: 1.w,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius ?? 8.r),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.w,
            ),
            
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius ?? 8.r),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.w,

          ), ),
          filled: true,
            fillColor: const Color(0xffE8ECF4),
            
         
        ),
        keyboardType: keyboardType,
      
        obscureText:  obscureText ?? false,
        
            
      ),
    );
  }
}
