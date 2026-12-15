import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomListViewWidget extends StatelessWidget {
  const CustomListViewWidget({
    super.key,
     
    required this.onSelected,
    required this.selectedIndex,
    this.categories = const [
      'general',
      'business',
      'entertainment',
      'technology',
    ],
  });

  final List<String> categories;
  final int selectedIndex ;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SizedBox(
        height: 32.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          separatorBuilder: (_, __) => SizedBox(width: 10.w),
          itemBuilder: (context, index) {
            final isSelected = index == selectedIndex;
            return GestureDetector(
              onTap: () => onSelected(index),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFE9EEFA)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(56.r),
                  border: Border.all(
                    color: const Color(0xFFE9EEFA),
                    width: 1.w,
                  ),
                ),
                child: Text(categories[index]).tr(),
              ),
            );
          },
        ),
      ),
    );
  }
}