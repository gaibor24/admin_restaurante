import 'package:dartz/dartz.dart';

import '../entities/responses/auth/login_response.dart';
import '../exceptions/data_exception.dart';
import '../implements/auth_implement.dart';
import 'api_remote.dart';

class AuthRemote extends AuthImplement {
  @override
  Future<Either<DataException, LoginResponse>> signIn({
    required String email,
    required String password,
  }) async {
    final response = await ApiRemote.safeApiCall(
      url: 'auth/login/',
      method: HttpMethod.POST,
      body: {'email': email, 'password': password},
      fromMap: LoginResponse.fromMap,
    );

    return response;
  }

  @override
  Future<Either<DataException, bool>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String phone,
  }) async {
    final response = await ApiRemote.safeApiCall(
      url: 'auth/register/',
      method: HttpMethod.POST,
      body: {
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
        'phone': phone,
      },
      fromMap: (_) => true,
    );

    return response;
  }
}
