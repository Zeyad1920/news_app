import 'package:dio/dio.dart';
import 'package:new_app/core/networking/api_endpoint.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';


class DioHelper {
  static Dio? dio;
  static initializeDio() {
    dio ??= Dio(
      BaseOptions(
        baseUrl: ApiEndpoint.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      

      ),

    );
    dio!.interceptors.add(
      PrettyDioLogger(
        
      ),
    );
  }

  static getRequest(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio!.get(
        endpoint,
        queryParameters: queryParameters,
      );

      return response;
    } catch (error) {
      throw Exception('Failed to fetch data: $error');
    }
  }

  static postRequest(String endpoint, {Map<String, dynamic>? data}) async {
    try {
      final response = await dio!.post(endpoint, data: data);
      return response;
    } catch (error) {
      throw Exception('Failed to post data: $error');
    }
  }
}
