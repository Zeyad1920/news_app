import 'dart:developer' show log;

import 'package:new_app/core/constants/constants.dart';
import 'package:new_app/core/networking/api_endpoint.dart';
import 'package:new_app/core/networking/dio_helper.dart';
import 'package:new_app/feature/home/models/top_headline_model.dart';

class HomeScreenServices {
  Future<List<Article>> getTopHeadlines({String category = 'technology'}) async {
    final response = await DioHelper.getRequest(
      ApiEndpoint.topHeadlinesEndpoint,
      queryParameters: {
        'country': 'us',
        'category': category,
        'apiKey': Constants.apiKey,
      },
    );
    if (response.statusCode == 200) {
      TopHeadlineModel topHeadlinesModel = TopHeadlineModel.fromJson(response.data);
      log('Articles count: ${topHeadlinesModel.articles?.length}');
      log('First title: ${topHeadlinesModel.articles?.first.title}');

      return topHeadlinesModel .articles ?? [];
    } else {
      throw Exception('Failed to fetch top headlines');
    }

  }
}
