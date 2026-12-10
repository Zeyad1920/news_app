import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    super.key,
  });

  @override
  Size get preferredSize => Size.fromHeight(127.h);
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 127.h,
      title: const Text('explore').tr(),
      backgroundColor: Color(0xFFE9EEFA),
      actions: [
        IconButton(
          onPressed: () {
            // Handle search button press
          },
          icon: const Icon(Icons.search),
        ),
      ],
      
    );
  }
}