import 'package:dio/dio.dart';
import 'package:flutter_tmp/api/interceptors/refresh_interceptor.dart';

const appUrl = String.fromEnvironment(
  'BACKEND_URL',
  defaultValue: 'http://10.0.2.2:8080',
);

class AppClient {
  static final AppClient _instance = AppClient._internal();
  factory AppClient() => _instance;

  late final Dio _dio;

  AppClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: appUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        validateStatus: (status) {
          if (status == 401) return false;
          return true;
        },
      ),
    );

    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        request: true,
        requestHeader: true,
        responseHeader: true,
      ),
    );

    // _dio.interceptors.add(RefreshInterceptor());
  }

  Dio get dio => _dio;
}
