import 'package:admin_app/data/entities/requests/staff/add_staff_request.dart';
import 'package:admin_app/data/exceptions/data_exception.dart';
import 'package:admin_app/data/remotes/staff_remote.dart';
import 'package:admin_app/domain/modals/media/media.dart';
import 'package:admin_app/domain/modals/user/user_model.dart';
import 'package:dartz/dartz.dart';

class StaffRepository {
  final _remote = StaffRemote();

  Future<Either<DataException, UserModel>> getStaff() async {
    final response = await _remote.getStaff();
    return response.fold((l) => Left(l), (r) => Right(UserModel.fromMap(r)));
  }

  Future<Either<DataException, bool>> addStaff({
    required String email,
    required String firstName,
    required String lastName,
    required String phone,
    required PhotoEntityModel photo,
  }) async {
    final request = AddStaffRequest(
      email: email,
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      photo: photo,
    );

    final response = await _remote.addStaff(request: request);
    return response.fold((l) => Left(l), (r) => Right(r));
  }
}
