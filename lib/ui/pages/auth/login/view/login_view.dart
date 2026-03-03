// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routes/app_router_name.dart';
import '../../../../utils/response_utils.dart';
import '../../../../widgets/layouts/auth_layout.dart';
import '../cubit/login_cubit.dart';
import '../widgets/login_content.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Bienvenido',
      subtitle: 'Ingrese su credenciales',
      column: BlocProvider(
        create: (context) => LoginCubit(RepositoryProvider.of(context)),
        child: BlocListener<LoginCubit, LoginState>(
          listenWhen: (p, c) => p.status != c.status,
          listener: (context, state) async {
            await ResponseUtils.response(
              context,
              status: state.status,
              textError: state.textError,
              onComplete: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouterName.splash,
                  (_) => false,
                );
              },
            );
          },
          child: const LoginContent(),
        ),
      ),
    );
  }
}


// hugo@test.com
// 123456