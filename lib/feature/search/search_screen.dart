import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:new_app/core/constants/constants.dart';
import 'package:new_app/core/routing/app_routes.dart';
import 'package:new_app/feature/home/models/top_headline_model.dart';
import 'package:new_app/feature/home/widgets/article_itm_widget.dart';
import 'package:new_app/feature/search/services/search_screen_services.dart';
import 'package:new_app/feature/search/widgets/appbar_search_itm.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final SearchScreenServices _service = SearchScreenServices();
  late Future<List<Article>> _articlesFuture;

  @override
  void initState() {
    super.initState();
    _articlesFuture = _loadArticles();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<List<Article>> _loadArticles() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      return [];
    }
    return await _service.getSearchResults(query: query,language: Constants.lang);
  }

  String _formatDate(DateTime? date) =>
      date == null ? '' : DateFormat('yyyy-MM-dd').format(date);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSearchItm(
        searchController: _searchController,
        onSubmitted: (value) {
          setState(() {
            _articlesFuture = _loadArticles();
          });
        },
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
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
                            child: const Text('retry').tr(),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final articles = snapshot.data ?? [];
                if (articles.isEmpty) {
                  return  Center(child: Text('no articles').tr());
                }

                return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),

                  itemCount: articles.length,
                  itemBuilder: (context, index) {
                    final article = articles[index];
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}