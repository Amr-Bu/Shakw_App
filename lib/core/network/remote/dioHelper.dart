import 'dart:io';
import 'package:dio/dio.dart';


class DioHelper {
  static Dio? dio;
  static init() {
    dio = Dio(BaseOptions(
      connectTimeout:Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
      receiveDataWhenStatusError: true,
    ));
  }
  static Future<Response> getData(
      {required String url,
        Map<String, dynamic>? query,
        String lang = 'en',
        String? token}) async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': '${lang}',
      'Authorization': "Bearer ${token}"
    };
    return await dio!.get(url, queryParameters: query);
  }

  static Future<Response> postData(
      {required String url,
        Map<String, dynamic>? query,
         dynamic data,
        String? token,
        String lang = 'en'}) async {
    dio!.options.headers = {
      'Accept':'application/json',
      'Content-Type': 'application/json',
      'lang': '${lang}',
      'Authorization': "Bearer ${token}"
    };
    return await dio!.post(
      url,
      queryParameters: query,
      data: data,
    );
  }
  static Future<Response> putData(
      {required String url,
        Map<String, dynamic>? query,
        required dynamic data,
        String? token,
        String lang = 'en'}) async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': '${lang}',
      'Authorization': "Bearer ${token}"
    };
    return await dio!.put(
      url,
      queryParameters: query,
      data: data,
    );
  }
  static Future<Response> deleteData(
      {required String url,
        Map<String, dynamic>? query,
        dynamic data,
        String? token,
        String lang = 'en'}) async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': '${lang}',
      'Authorization': "Bearer ${token}"
    };
    return await dio!.delete(
      url,
      queryParameters: query,
      data: data,
    );
  }

}
