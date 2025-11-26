import 'package:dio/dio.dart';

abstract final class ApiConstants {
  const ApiConstants._();

  static final baseClientOptions = BaseOptions(
    baseUrl: 'https://rickandmortyapi.com/api', // TODO this veriable should be in env file
    connectTimeout: connectTimeout,
    sendTimeout: sendTimeout,
    receiveTimeout: receiveTimeout,
  );

  static const receiveTimeout = Duration(milliseconds: 600);
  static const connectTimeout = Duration(milliseconds: 600);
  static const sendTimeout = Duration(milliseconds: 600);
}
