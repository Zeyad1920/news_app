
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:new_app/core/routing/app_routes.dart';
import 'package:new_app/feature/home/home_screen.dart';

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
  builder: (context, state) => Container(),
),

      GoRoute(
  path: AppRoutes.searchDetailScreen,
  name: 'searchDetailScreen',
  builder: (context, state) => Container(),
),
    
 
  
     
      
    ],
  );
}