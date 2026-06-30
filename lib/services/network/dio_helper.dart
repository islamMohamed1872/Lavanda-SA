import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';

class DioHelper {
  static late Dio dio;

  static void init() {
    dio = Dio();
    // dio.interceptors.add(
    //   LogInterceptor(
    //     requestBody: true,
    //     responseBody: true,
    //     error: true,
    //     requestHeader: true,
    //     responseHeader: true,
    //   ),
    // );

  }

  static Map<String, dynamic> _getHeaders({String? token,  Map<String, dynamic>? extraHeaders,}) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
      if (extraHeaders != null) ...extraHeaders,
    };
  }

  static Future<Response> getData({
    required String url,
    String? token,
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? headers,
  }) async {
    try {
      return await dio.get(
        url,
        queryParameters: queryParams,
        options: Options(
          headers: _getHeaders(token: token, extraHeaders: headers),
        ),
      );
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  static Future<Response> postData({
    required String url,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? headers,
    String? token,
  }) async {
    try {
      return await dio.post(
        url,
        data:data!=null? jsonEncode(data):null,
        queryParameters:queryParams ,
        options: Options(
          headers: _getHeaders(token: token, extraHeaders: headers),
          contentType: Headers.jsonContentType,
          responseType: ResponseType.json,
        ),
      );
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  static Future<Response> patchData({
    required String url,
    required dynamic data,
    Map<String, dynamic>? queryParams,
    String? token,
  }) async {
    try {
      return await dio.patch(
        url,
        data: data is String ? data : jsonEncode(data),
        queryParameters: queryParams,
        options: Options(
          headers: _getHeaders(token: token),
          contentType: Headers.jsonContentType,
        ),
      );
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? headers,
    String? token,
  }) async {
    try {
      return await dio.delete(
        url,
        queryParameters: queryParams,
        options: Options(
          headers: _getHeaders(token: token,extraHeaders: headers),
        ),
      );
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  static Future<Response> putData({
    required String url,
    required dynamic data,
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? headers,
    String? token,
  }) async {
    try {
      late Options options;

      if (data is FormData) {
        // Don't set Content-Type for FormData - Dio handles it
        options = Options(
          headers: {
            'Accept': 'application/json',
            ...?headers,
            if (token != null) 'Authorization': 'Bearer $token',
          },
        );
      } else {

        final baseHeaders = {
          'Accept': 'application/json',
          ...?headers,
          if (token != null) 'Authorization': 'Bearer $token',
        };
        print("HEADERS: $baseHeaders");
        options = Options(
          headers: _getHeaders(token: token,extraHeaders: headers),
          contentType: Headers.jsonContentType,
        );
      }
      return await dio.put(
        url,
        data: data,
        queryParameters: queryParams,
        options: options,
      );
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  static Future<Response> postWithCustomHeaders({
    required String url,
    required dynamic data,
    required Map<String, dynamic> headers,
  }) async {
    try {
      return await dio.post(
        url,
        data: data,
        options: Options(headers: headers),
      );
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  static Future<Response> postJson({
    required String url,
    Map<String, dynamic>? data,
  }) {
    // dio.interceptors.add(LogInterceptor(requestBody: true));

    return dio.post(
      url,
      data: jsonEncode(data ?? {}), // 🔥 FORCE STRING BODY
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
  }



  static void _handleError(DioException e) {
    String message = '';
    if (e.response != null) {
      message =
      'Error ${e.response?.statusCode}: ${e.response?.statusMessage}';
    } else if (e.error is SocketException) {
      message = 'Network error - check your connection';
    } else {
      message = e.message ?? 'Unknown error occurred';
    }
    print('DioHelper Error: $message');
    print('Response: ${e.response?.data}');
  }
}