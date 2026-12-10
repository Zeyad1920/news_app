import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/feature/home/widgets/appbar_widget.dart';
import 'package:new_app/feature/home/widgets/article_itm_widget.dart';
import 'package:new_app/feature/home/widgets/custom_list_view_widget.dart';
import 'package:new_app/feature/home/widgets/top_headline_itm_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          CustomListViewWidget(
            selectedIndex: selectedIndex,
            onSelected: (index) {
              setState(() {
      
                selectedIndex = index;
              });  
      
              // Handle category selection
            },
          ),
          SizedBox(height: 24.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TopHeadlineItmWidget(
              title: 'Sample Headline',
              imageUrl: 'https://picsum.photos/600/300',
              date: '2023-06-01',
              name: 'Zeyad Ahmed',
            ),
          ),
          Expanded(
  child: ListView.builder(
    padding: EdgeInsetsDirectional.only(end: 16.w),
    itemCount: 10, // Replace with your actual item count
    
    
    itemBuilder: (context, index) {
      return ArticleItmWidget(
         title: 'Sample Headline',
              imageUrl: 'https://picsum.photos/600/300',
              date: '2023-06-01',
              name: 'Zeyad Ahmed',
      );
    },
  ),
),
      
        ],
      ),
    );
  }
}
