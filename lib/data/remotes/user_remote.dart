import 'package:admin_app/data/api/end_points_constants.dart';
import 'package:admin_app/data/entities/responses/user/user_response.dart';
import 'package:admin_app/data/exceptions/data_exception.dart';
import 'package:admin_app/data/implements/user_implement.dart';
import 'package:admin_app/data/remotes/api_remote.dart';
import 'package:dartz/dartz.dart';

class UserRemote extends UserImplement {
  @override
  Future<Either<DataException, UserResponse>> getUser() async {
    final response = await ApiRemote.safeApiCall(
      url: EndPointsConstants.user,
      method: HttpMethod.GET,
      fromMap: UserResponse.fromMap,
    );

    return response;
  }
}
