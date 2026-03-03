// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../presentation/presentation.dart';
import '../../../../core/routes/app_router_name.dart';
import '../cubit/login_cubit.dart';

class LoginContent extends StatelessWidget {
  const LoginContent({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final cubit = context.read<LoginCubit>();

    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        return Column(
          spacing: 25,
          children: [
            Column(
              spacing: 15,
              children: [
                CustomInput(
                  backgroundColor: theme.cardColor,
                  labelText: 'Correo electronico',
                  validationType: InputValidationType.requiredEmail,
                  prefixDynamic: Icons.email_outlined,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: cubit.onChangeEmail,
                ),
                CustomInput(
                  backgroundColor: theme.cardColor,
                  labelText: 'Contraseña',
                  prefixDynamic: Icons.lock_outline_rounded,
                  obscureText: true,
                  onChanged: cubit.onChangePassword,
                  onCompleted: cubit.login,
                ),
              ],
            ),
            Column(
              spacing: 12,
              children: [
                CustomButton(
                  width: size.width,
                  value: 'Iniciar Sesión',
                  onTap: cubit.login,
                ),
                CustomTextButton(
                  onTap: () {
                    Navigator.pushNamed(context, AppRouterName.register);
                  },
                  value: '¿No tienes cuenta? Regístrate',
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
