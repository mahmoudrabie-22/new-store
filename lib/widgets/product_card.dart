
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_store_app/data/model/product_model.dart';
import 'package:new_store_app/widgets/curved_bottom_clipper.dart';


class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final double bagRadius = 24.r;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── IMAGE SECTION ──────────────────────────────────
            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Rounded image fills the whole top section
                  ClipPath(
                    clipper: CurvedBottomClipper(),
                    child: Hero(
                      createRectTween: (Rect? begin, Rect? end) {
                        return RectTween(begin: begin, end: end);
                      },
                      flightShuttleBuilder:
                          (
                            flightContext,
                            animation,
                            flightDirection,
                            fromHeroContext,
                            toHeroContext,
                          ) => toHeroContext.widget,
                      tag: product.id,
                      child: Container(
                        height: double.infinity, // Set the height of your image
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18.r),
                          image: DecorationImage(
                            image: NetworkImage(product.image),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Heart / Favourite button – top right inside image
                  Positioned(
                    top: 5.h,
                    right: 5.w,
                    child: GestureDetector(
                      onTap: onFavoriteTap,
                      child: Container(
                        width: 30.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.8),
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(blurRadius: 4)],
                        ),
                        child: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 15.sp,
                          color: isFavorite
                              ? Colors.redAccent
                              : const Color(0xFF1A1A2E),
                        ),
                      ),
                    ),
                  ),

                  // Navy bag button – overlaps the bottom edge of the image
                  Positioned(
                    bottom: -bagRadius,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: bagRadius * 2,
                      height: bagRadius * 2,
                      decoration: const BoxDecoration(
                        color: Color(0xff061023),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/bag-2.svg',
                          width: 24.w,
                          height: 24.h,
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Space to clear the overlapping bag button
            SizedBox(height: bagRadius + 10.h),

            // ── TEXT SECTION ───────────────────────────────────
            // Product name
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                product.title,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF061023),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 4.h),

            // Price
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                r'$'
                '${product.price}',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF061023),
                ),
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 12.h),
          ],
        ),
      ),
    );
  }
}
