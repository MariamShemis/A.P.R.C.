import 'package:a_p_r_c/core/costants/assets_manager.dart';
import 'package:a_p_r_c/core/costants/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LogoApp extends StatelessWidget {
  const LogoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80.w,
          height: 80.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(2.r),
            child: Image.asset(ImageAssets.logoApp),
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          "A.P.R.C",
          style: GoogleFonts.playfairDisplay(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            color: ColorManager.blackText,
          ),
        ),
      ],
    );
  }
}
