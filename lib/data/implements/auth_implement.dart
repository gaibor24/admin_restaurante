import 'package:dartz/dartz.dart';

import '../entities/responses/auth/login_response.dart';
import '../exceptions/data_exception.dart';

abstract class AuthImplement {
  Future<Either<DataException, LoginResponse>> signIn({
    required String email,
    required String password,
  });

  Future<Either<DataException, bool>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String phone,
  });
}
