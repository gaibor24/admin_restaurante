import 'package:admin_app/data/data.dart';

class UserEntityModel {
  final String userId;
  final String firstName;
  final String lastName;
  final String imageUrl;

  UserEntityModel({
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.imageUrl,
  });

  factory UserEntityModel.fromMap(UserEntityResponse response) {
    return UserEntityModel(
      userId: response.userId,
      firstName: response.firstName,
      lastName: response.lastName,
      imageUrl: response.imageUrl,
    );
  }
}
