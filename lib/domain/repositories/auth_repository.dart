import 'package:admin_app/data/remotes/auth_remote.dart';
import 'package:dartz/dartz.dart';

import '../../data/exceptions/data_exception.dart';
import '../../data/repositories/token_repository.dart';

class AuthRepository {
  final _remote = AuthRemote();

  Future<Either<DataException, bool>> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _remote.signIn(email: email, password: password);
    return response.fold((l) => Left(l), (r) async {
      if (r.accessToken.isNotEmpty) {
        await TokenRepository().setAccessToken(r.accessToken);
        return const Right(true);
      } else {
        return const Left(DataException(message: 'Token is empty'));
      }
    });
  }

  Future<Either<DataException, bool>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String phone,
  }) async {
    final response = await _remote.register(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
      phone: phone,
    );
    return response.fold((l) => Left(l), (r) => Right(r));
  }
}
