class RegisterRequest {
  final String firstName;
  final String lastName;
  final String idNumber;
  final String email;
  final String password;
  final String phone;
  final int day;
  final int month;
  final int year;

  const RegisterRequest({
    required this.firstName,
    required this.lastName,
    required this.idNumber,
    required this.email,
    required this.password,
    required this.phone,
    required this.day,
    required this.month,
    required this.year,
  });

  Map<String, dynamic> toMap() {
    final map = {
      'email': email,
      'password': password,
      'nombre': firstName,
      'apellido': lastName,
      'telefono': phone,
      'fecha_nacimiento': '$year-$month-$day',
      'dni': idNumber,
    };

    print('result ==> $map');

    return map;
  }
}
