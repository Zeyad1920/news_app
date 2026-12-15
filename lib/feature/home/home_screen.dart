import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:new_app/core/routing/app_routes.dart';
import 'package:new_app/feature/home/models/top_headline_model.dart';
import 'package:new_app/feature/home/services/home_screen_services.dart';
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
  final _services = HomeScreenServices();

  final List<String> _categories = const [
    'general',
    'business',
    'entertainment',
    'technology',
  ];

  int selectedIndex = 0;
  late Future<List<Article>> _articlesFuture;

  @override
  void initState() {
    super.initState();
    _articlesFuture = _loadArticles();
  }

  Future<List<Article>> _loadArticles() {
    return _services.getTopHeadlines(category: _categories[selectedIndex]);
  }

  void _onCategorySelected(int index) {
    setState(() {
      selectedIndex = index;
      _articlesFuture = _loadArticles(); // طلب جديد للكاتيجوري المختارة
    });
  }

  String _formatDate(DateTime? date) =>
      date == null ? '' : DateFormat('yyyy-MM-dd').format(date);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsetsDirectional.only(start: 16.w),
            child: CustomListViewWidget(
              categories: _categories,
              selectedIndex: selectedIndex,
              onSelected: _onCategorySelected,
            ),
          ),
          SizedBox(height: 24.h),
          Expanded(
            child: FutureBuilder<List<Article>>(
              future: _articlesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Something went wrong\n${snapshot.error}',
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 12.h),
                          ElevatedButton(
                            onPressed: () => setState(
                              () => _articlesFuture = _loadArticles(),
                            ),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final articles = snapshot.data ?? [];
                if (articles.isEmpty) {
                  return const Center(child: Text('No articles'));
                }

                final top = articles.first;
                final rest = articles.skip(1).toList();

                return ListView.builder(itemBuilder: (context, index) {
                    if (index == 0) {
                      return TopHeadlineItmWidget(
                        onTap: () {
                          GoRouter.of(context).push(AppRoutes.newsDetailScreen,extra: top);

                        },
                        title: top.title ?? '',
                        imageUrl: top.urlToImage ?? '',
                        date: _formatDate(top.publishedAt),
                        name: top.author ?? top.source?.name ?? '',
                      );
                    }

                    final article = rest[index - 1];
                    return ArticleItmWidget(
                       onTap: () {
                                    GoRouter.of(context).push(AppRoutes.newsDetailScreen,extra: article);

                        
                      },
                      title: article.title ?? '',
                      imageUrl: article.urlToImage ?? '',
                      date: _formatDate(article.publishedAt),
                      name: article.author ?? article.source?.name ?? '',
                    );
                  },
                  itemCount: articles.length,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}