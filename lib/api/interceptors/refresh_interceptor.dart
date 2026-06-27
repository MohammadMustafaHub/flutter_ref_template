import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const appUrl = String.fromEnvironment(
  'BACKEND_URL',
  defaultValue: 'http://10.0.2.2:8080',
);

const refreshPath = '/auth/tokens/refresh';

class RefreshInterceptor extends QueuedInterceptor {
  final FlutterSecureStorage _storage = FlutterSecureStorage();
  Completer<String?>? _refreshCompleter;
  final String _refreshTokenKey = 'refresh_token';
  final String _accessTokenKey = 'access_token';

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.read(key: _accessTokenKey);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.requestOptions.path.contains(refreshPath)) {
      return handler.next(err);
    }
    if (err.response?.statusCode == 401) {
      try {
        final newToken = await _refreshTokenThreadSafe();
        if (newToken != null) {
          final opts = err.requestOptions;
          opts.headers['Authorization'] = 'Bearer $newToken';
          final retryDio = Dio(
            BaseOptions(
              baseUrl: opts.baseUrl,
              headers: opts.headers,
              connectTimeout: opts.connectTimeout,
              receiveTimeout: opts.receiveTimeout,
            ),
          );
          final response = await retryDio.fetch(opts);
          return handler.resolve(response);
        }
      } catch (e) {
        // fall through to next handler
      }
    }
    return handler.next(err);
  }

  Future<String?> _refreshTokenThreadSafe() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }
    _refreshCompleter = Completer<String?>();
    try {
      final newToken = await _refreshToken();
      _refreshCompleter!.complete(newToken);
      return newToken;
    } catch (e) {
      _refreshCompleter!.complete(null);
      return null;
    } finally {
      _refreshCompleter = null;
    }
  }

  Future<String?> _refreshToken() async {
    final refreshToken = await _storage.read(key: _refreshTokenKey);
    if (refreshToken == null) {
      await _storage.delete(key: _accessTokenKey);
      await _storage.delete(key: _refreshTokenKey);
      return null;
    }
    try {
      final client = Dio(
        BaseOptions(
          baseUrl: appUrl,
          headers: {'Content-Type': 'application/json'},
        ),
      );
      final res = await client.post(
        refreshPath,
        data: {'refreshToken': refreshToken},
      );
      if (res.statusCode == 200 && res.data['data']['accessToken'] != null) {
        final newToken = res.data['data']['accessToken'] as String;
        await _storage.write(key: 'access_token', value: newToken);
        return newToken;
      }
    } catch (e) {
      debugPrint('Token refresh failed: $e');
    }
    return null;
  }
}
