import 'package:dartz/dartz.dart';

import '../entities/entities.dart';
import '../entities/requests/staff/add_staff_request.dart';
import '../exceptions/data_exception.dart';

abstract class StaffImplement {
  Future<Either<DataException, UserResponse>> getStaff();

  Future<Either<DataException, bool>> addStaff({
    required AddStaffRequest request,
  });
}
