import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.h,
      decoration: BoxDecoration(
        color: const Color(0xffF4F4F4),
        borderRadius: BorderRadius.circular(15.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(width: 20.w,),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Shop wit us!',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff061023),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Get 40% Off for\nall iteams',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff061023),
                    height: 1.5.h,
                  ),
                ),
                SizedBox(height: 14.h),
                Row(
                  children: [
                    const Text(
                      'Shop Now',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                    const SizedBox(width: 6),
                    SvgPicture.asset('assets/arrow_forward.svg'),
                  ],
                ),
              ],
            ),
          ),
          Image.asset('assets/man.png', fit: BoxFit.contain, width: 130.w),
          SizedBox(width: 16.w,)
        ],
      ),
    );
  }
}
  
 
