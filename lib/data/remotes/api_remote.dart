// ignore_for_file: constant_identifier_names

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../api/api.dart';
import '../exceptions/data_exception.dart';

enum HttpMethod { GET, POST, PUT, PATCH, DELETE }

class ApiRemote {
  static Future<Either<DataException, T>> safeApiCall<T>({
    required String url,
    Dio? dio,
    required HttpMethod method,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? body,
    FormData? formData,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromMap,
  }) async {
    print('end point == $url');
    print('request data == $body');
    try {
      final dioClient = dio ?? Api().tokenDio;

      final response = await dioClient.request(
        url,
        queryParameters: queryParameters,
        data: formData ?? body,
        options: Options(method: method.name, headers: headers),
      );

      print('data ==> ${response.data}');

      if (response.data != null) {
        return Right(fromMap(response.data));
      } else {
        return const Left(
          DataException(message: "Ocurrió un error inesperado"),
        );
      }
    } on DioException catch (e) {
      print('data error 1 ${e.response?.data.toString()}');
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        return const Left(
          DataException(
            message:
                "No hay conexión a Internet. Verifica tu red e inténtalo nuevamente.",
          ),
        );
      }

      return Left(DataException.fromMap(e.response?.data));
    } catch (e) {
      print('data error 2 ${e.toString()}');
      return Left(
        DataException(message: "Ocurrió un error inesperado: ${e.toString()}"),
      );
    }
  }
}
