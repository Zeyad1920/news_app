import 'dart:developer' show log;

import 'package:new_app/core/constants/constants.dart';
import 'package:new_app/core/networking/api_endpoint.dart';
import 'package:new_app/core/networking/dio_helper.dart';
import 'package:new_app/feature/home/models/top_headline_model.dart';

class SearchScreenServices {
  Future<List<Article>> getSearchResults({String query = '',
  required String language,}) async {
    final response = await DioHelper.getRequest(
      ApiEndpoint.searchEndpoint,
      queryParameters: {
        'q': query,
        'apiKey': Constants.apiKey,
        'language': language
        
      },
    );
    if (response.statusCode == 200) {
      TopHeadlineModel topHeadlinesModel = TopHeadlineModel.fromJson(response.data);
      log('Articles count: ${topHeadlinesModel.articles?.length}');

      return topHeadlinesModel .articles ?? [];
    } else {
      throw Exception('Failed to fetch search results');
    }

  }
}
