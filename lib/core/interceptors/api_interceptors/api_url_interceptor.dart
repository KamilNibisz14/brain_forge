import 'package:brain_forge/core/interceptors/api_constants.dart';
import 'package:dio/dio.dart';

class ApiClientUrlInterceptor extends Interceptor {
  const ApiClientUrlInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.baseUrl = ApiConstants.baseClientOptions.baseUrl;
    super.onRequest(options, handler);
  }
}
