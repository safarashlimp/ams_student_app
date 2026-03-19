import 'package:ams_student_app/common/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppSuffixIcon extends StatelessWidget {
  final Image imageswant;
  const CustomAppSuffixIcon({super.key, required this.imageswant});
  

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
           // border:Border.all(),
            borderRadius: BorderRadius.circular(20),
            color: AppColor.grey
          ),
        ),
      Positioned(
        top: 10,
        left: 10,
        right: 10,
        bottom: 10,
        child: SizedBox(
          width: 20.w,
          height: 20.h,
          child: imageswant) )
      ],
    );
  }
}