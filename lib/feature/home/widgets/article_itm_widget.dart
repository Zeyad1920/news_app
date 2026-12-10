import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArticleItmWidget extends StatelessWidget {
  const ArticleItmWidget({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.date,
    required this.name,
    this.onTap,
  });

  final String title;
  final String imageUrl;
  final String date;
  final String name;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all( 16.0),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        date,
                        style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                width: 110.w,
                height: 90.h,
                fit: BoxFit.cover,
                placeholder: (context, url) => SizedBox(
                  width: 110.w,
                  height: 90.h,
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => SizedBox(
                  width: 110.w,
                  height: 90.h,
                  child: const Center(child: Icon(Icons.broken_image)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}