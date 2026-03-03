// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:admin_app/data/data.dart';

import 'user_entity_model.dart';

class UserModel {
  final List<UserEntityModel> staff;
  final UserEntityModel? user;

  UserModel({required this.staff, this.user});

  factory UserModel.fromMap(UserResponse response) {
    return UserModel(
      staff: List<UserEntityModel>.from(
        response.staff.map<UserEntityModel>((x) => UserEntityModel.fromMap(x)),
      ),
      user: response.user != null
          ? UserEntityModel.fromMap(response.user!)
          : null,
    );
  }
}
