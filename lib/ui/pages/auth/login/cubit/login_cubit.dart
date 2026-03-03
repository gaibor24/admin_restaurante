import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../domain/repositories/auth_repository.dart';
import '../../../../../presentation/presentation.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authRepository) : super(const LoginState());

  final AuthRepository authRepository;

  void onChangeEmail(String value, bool isValid) {
    emit(state.copyWith(email: value, isValidEmail: isValid));
  }

  void onChangePassword(String value, bool isValid) {
    emit(state.copyWith(password: value));
  }

  void login() async {
    emit(state.copyWith(status: StatusPage.loading));

    final message = _textError();

    if (message.isNotEmpty) {
      emit(state.copyWith(status: StatusPage.error, textError: message));
      return;
    }

    final response = await authRepository.signIn(
      email: state.email,
      password: state.password,
    );

    response.fold(
      (l) {
        emit(
          state.copyWith(
            status: StatusPage.error,
            textError: 'Correo o contraseña incorrecto',
          ),
        );
      },
      (r) {
        emit(state.copyWith(status: StatusPage.complete));
      },
    );
  }

  String _textError() {
    if (state.email.isEmpty) {
      return 'Porfavor ingrese un correo';
    } else if (!state.isValidEmail) {
      return 'Correo invalido';
    } else if (state.password.isEmpty) {
      return 'Porfavor ingrese su contraeña';
    }
    return '';
  }
}
