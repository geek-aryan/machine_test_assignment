import 'package:dio/dio.dart';
import '../storage/storage_service.dart';

class DioInterceptor extends Interceptor {
  @override
  void onRequest(options, handler) {
    final token = StorageService.token;

    if (token != null) {
      options.headers['Authorization'] = "Bearer $token";
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, handler) {
    print("API Error: ${err.message}");

    super.onError(err, handler);
  }
}
