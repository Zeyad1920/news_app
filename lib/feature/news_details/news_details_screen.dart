import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:new_app/feature/home/models/top_headline_model.dart';

class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    final date = article.publishedAt == null
        ? ''
        : DateFormat('yyyy-MM-dd').format(article.publishedAt!);

    return Scaffold(
      appBar: AppBar(title: Text(article.source?.name ?? '')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if ((article.urlToImage ?? '').isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: CachedNetworkImage(
                  imageUrl: article.urlToImage!,
                  width: double.infinity,
                  height: 220.h,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => SizedBox(
                    height: 220.h,
                    child: const Center(child: Icon(Icons.broken_image)),
                  ),
                ),
              ),
            SizedBox(height: 16.h),
            Text(
              article.title ?? '',
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.h),
            Text(
              '${article.author ?? article.source?.name ?? ''}  •  $date',
              style: TextStyle(fontSize: 13.sp, color: Colors.grey),
            ),
            SizedBox(height: 16.h),
            Text(
              article.description ?? '',
              style: TextStyle(fontSize: 15.sp, height: 1.5),
            ),
            SizedBox(height: 12.h),
            Text(
              article.content ?? '',
              style: TextStyle(fontSize: 14.sp, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}