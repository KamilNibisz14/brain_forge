import 'package:brain_forge/core/client/api_client.dart';
import 'package:brain_forge/core/interceptors/api_constants.dart';
import 'package:brain_forge/core/interceptors/api_interceptors/api_interceptor.dart';
import 'package:brain_forge/core/interceptors/api_interceptors/api_url_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@module
abstract class AppModules {

  @lazySingleton
  Dio get dio => buildDio(ApiConstants.baseClientOptions);


  @lazySingleton
  ApiClient get apiClient => ApiClient(dio);

}

Dio buildDio(BaseOptions options) {
  return Dio()
    ..options = options
    ..interceptors.addAll([
      const ApiClientUrlInterceptor(),
      ApiInterceptor(_buildBaseDio()),
      LogInterceptor(logPrint: (o) {}, responseBody: true, requestHeader: false, responseHeader: false),
    ]);
}


Dio _buildBaseDio() => Dio();
