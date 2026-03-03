import 'package:admin_app/data/api/end_points_constants.dart';
import 'package:admin_app/data/entities/requests/staff/add_staff_request.dart';
import 'package:admin_app/data/entities/responses/user/user_response.dart';
import 'package:admin_app/data/exceptions/data_exception.dart';
import 'package:admin_app/data/implements/staff_implement.dart';
import 'package:admin_app/data/remotes/api_remote.dart';
import 'package:dartz/dartz.dart';

class StaffRemote extends StaffImplement {
  @override
  Future<Either<DataException, UserResponse>> getStaff() async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.waiters,
      method: HttpMethod.GET,
      fromMap: UserResponse.fromMap,
    );

    return response;
  }

  @override
  Future<Either<DataException, bool>> addStaff({
    required AddStaffRequest request,
  }) async {
    final data = await request.createMap();
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.waitersCreate,
      method: HttpMethod.POST,
      formData: data,
      fromMap: (_) => false,
    );

    return response;
  }
}
