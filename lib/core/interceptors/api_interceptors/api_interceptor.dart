
import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  const ApiInterceptor(this._retryDio);

  final Dio _retryDio;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    handler.next(err);
  }
}
