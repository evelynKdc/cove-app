import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage secureStorage;

  AuthInterceptor({required this.secureStorage});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isPublicAuthRoute = options.path == '/auth/register' ||
                              options.path == '/auth/login/challenge' ||
                              options.path == '/auth/login/verify';
    if (isPublicAuthRoute) {
      return handler.next(options);
    }

    final token = await secureStorage.read(key: 'access_token');

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }
}