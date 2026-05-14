import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CurvedBottomClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Start at top left
    path.lineTo(0, 0);
    // Go down the left side
    path.lineTo(0, size.height);

    // Define curve properties
    double center = size.width / 2;
    double curveWidth = 110.w; // The total width of the cutout
    double curveDepth = 30.h; // How deep the curve goes into the image

    double startX = center - (curveWidth / 2);
    double endX = center + (curveWidth / 2);

    // Draw a straight line to the start of the curve
    path.lineTo(startX, size.height);

    // First half of the curve (going UP)
    path.cubicTo(
      startX + (curveWidth / 3),
      size.height,
      startX + (curveWidth / 4.5),
      size.height - curveDepth,
     center,
     size.height - curveDepth,
    );

    // Second half of the curve (going DOWN)
    path.cubicTo(
      endX - (curveWidth / 4.5),
      size.height - curveDepth,
      endX - (curveWidth / 3),
      size.height,
      endX,
      size.height,
    );

    // Draw a straight line to the bottom right
    path.lineTo(size.width, size.height);
    // Draw a straight line to the top right
    path.lineTo(size.width, 0);

    // Close the path to form the shape
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
