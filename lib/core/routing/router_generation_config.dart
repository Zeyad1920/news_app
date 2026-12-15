
import 'package:go_router/go_router.dart';
import 'package:new_app/core/routing/app_routes.dart';
import 'package:new_app/feature/home/home_screen.dart';
import 'package:new_app/feature/home/models/top_headline_model.dart';
import 'package:new_app/feature/news_details/news_details_screen.dart';
import 'package:new_app/feature/search/search_screen.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.homeScreen,
    routes: [
     
      GoRoute(
  path: AppRoutes.homeScreen,
  name: 'homeScreen',
  builder: (context, state) => const HomeScreen(),
),

      GoRoute(
  path: AppRoutes.searchScreen,
  name: 'searchScreen',
  builder: (context, state) =>  SearchScreen(),
),

      GoRoute(
  path: AppRoutes.newsDetailScreen,
  name: 'searchDetailScreen',

  
  builder: (context, state) {
     final article = state.extra as Article?;
    if (article == null) return const HomeScreen();
    return NewsDetailsScreen(article: article);
    
  },
),
    
 
  
     
      
    ],
  );
}