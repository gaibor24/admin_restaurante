import 'package:admin_app/data/remotes/user_remote.dart';
import 'package:dartz/dartz.dart';

import '../../data/exceptions/data_exception.dart';
import '../modals/user/user_model.dart';

class UserRepository {
  final _remote = UserRemote();

  Future<Either<DataException, UserModel>> getUser() async {
    final response = await _remote.getUser();
    return response.fold((l) => Left(l), (r) => Right(UserModel.fromMap(r)));
  }
}
