import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding:  EdgeInsets.symmetric(horizontal: 20.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xffffffff) : Color(0xfff6f6f6),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color:isSelected ? Color(0xffE6EAF4).withAlpha(128) : Colors.transparent,
              blurRadius: 15,
              offset: Offset(0, 2),
              spreadRadius: 0
              
            ),
          ],
          
        ),
      
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
            color: Color(0xff061023),
          ),
        ),
      ),
    );
  }
}
