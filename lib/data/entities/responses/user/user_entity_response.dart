class UserEntityResponse {
  final String userId;
  final String firstName;
  final String lastName;
  final String imageUrl;

  UserEntityResponse({
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.imageUrl,
  });

  factory UserEntityResponse.fromMap(Map<String, dynamic> map) {
    return UserEntityResponse(
      userId: map['id'] ?? '',
      firstName: map['first_name'] ?? '',
      lastName: map['last_name'] ?? '',
      imageUrl: map['profile_image'] ?? '',
    );
  }
}
