import 'user_entity_response.dart';

class UserResponse {
  final List<UserEntityResponse> staff;
  final UserEntityResponse? user;

  UserResponse({required this.staff, this.user});

  factory UserResponse.fromMap(Map<String, dynamic> map) {
    return UserResponse(
      staff: ((map['data'] ?? []) as List).map((e) {
        return UserEntityResponse.fromMap(e);
      }).toList(),
      user: map['user'] != null
          ? UserEntityResponse.fromMap(map['user'])
          : null,
    );
  }
}
