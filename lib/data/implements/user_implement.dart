import 'package:dartz/dartz.dart';

import '../entities/entities.dart';
import '../exceptions/data_exception.dart';

abstract class UserImplement {
  Future<Either<DataException, UserResponse>> getUser();
}
