// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'login_cubit.dart';

class LoginState extends Equatable {
  const LoginState({
    this.status = StatusPage.initial,
    this.email = '',
    this.password = '',
    this.isValidEmail = false,
    this.isValidPassword = false,
    this.textError = '',
  });

  final StatusPage status;
  final String email;
  final bool isValidEmail;
  final String password;
  final bool isValidPassword;
  final String textError;

  @override
  List<Object> get props => [
        status,
        email,
        password,
        isValidEmail,
        isValidPassword,
        textError,
      ];

  LoginState copyWith({
    StatusPage? status,
    String? email,
    bool? isValidEmail,
    String? password,
    bool? isValidPassword,
    String? textError,
  }) {
    return LoginState(
      status: status ?? this.status,
      email: email ?? this.email,
      isValidEmail: isValidEmail ?? this.isValidEmail,
      password: password ?? this.password,
      isValidPassword: isValidPassword ?? this.isValidPassword,
      textError: textError ?? this.textError,
    );
  }
}
