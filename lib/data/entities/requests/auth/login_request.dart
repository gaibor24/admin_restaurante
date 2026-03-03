class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toMap() {
    final map = {'email': email, 'password': password};

    return map;
  }
}
