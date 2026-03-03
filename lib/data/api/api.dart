// ignore_for_file: deprecated_member_use

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import 'api_constants.dart';
import 'api_interceptors.dart';
import 'response_interceptors.dart';

class Api {
  late final Dio dio;
  late final Dio tokenDio;
  late final Dio dioFormData;

  /// Language set in Español
  static String currentLanguage = 'es';
  static String version = '1.0.0';
  static String timezone = DateTime.now().timeZoneName;

  static void changeCurrentLanguage(String language, String newVersion) {
    currentLanguage = language;
    version = newVersion; // ✅ corregido
  }

  Api._internal() {
    dio = _createDio();
    tokenDio = _createTokenDio();
    dioFormData = _createDioFormData();
  }

  static Api? _instance;

  factory Api() {
    _instance ??= Api._internal();
    return _instance!;
  }

  /// ----------------------------
  ///     DIO CONFIG creators
  /// ----------------------------

  static Dio _createTokenDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.url,
        connectTimeout: const Duration(minutes: 2),
        receiveTimeout: const Duration(minutes: 2),
        sendTimeout: const Duration(minutes: 2),
      ),
    );

    (dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
        (client) {
      client.badCertificateCallback = (cert, host, port) => true;
      return client;
    };

    dio.options.headers.addAll({
      "Time-zone": timezone,
      "App-Version": version,
      'Content-Type': 'application/json',
    });

    dio.interceptors.addAll([
      AppInterceptors(dio),
      ResponseInterceptors(dio),
    ]);

    return dio;
  }

  static Dio _createDioFormData() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.url,
        connectTimeout: const Duration(minutes: 2),
        receiveTimeout: const Duration(minutes: 2),
        sendTimeout: const Duration(minutes: 2),
      ),
    );

    (dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
        (client) {
      client.badCertificateCallback = (cert, host, port) => true;
      return client;
    };

    dio.options.headers.addAll({
      "Time-zone": timezone,
      "App-Version": version,
      'Content-Type': 'application/x-www-form-urlencoded',
    });

    dio.interceptors.addAll([
      AppInterceptors(dio),
      ResponseInterceptors(dio),
    ]);

    return dio;
  }

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.url,
        connectTimeout: const Duration(minutes: 2),
        receiveTimeout: const Duration(minutes: 2),
        sendTimeout: const Duration(minutes: 2),
        headers: {
          Headers.contentTypeHeader: Headers.jsonContentType,
          Headers.acceptHeader: Headers.jsonContentType,
        },
      ),
    );

    (dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
        (client) {
      client.badCertificateCallback = (cert, host, port) => true;
      return client;
    };

    dio.options.headers.addAll({"Time-zone": timezone, "App-Version": version});

    dio.interceptors.addAll([
      AppInterceptors(dio),
      ResponseInterceptors(dio),
    ]);

    return dio;
  }
}
