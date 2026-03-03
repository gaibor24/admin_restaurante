// ignore_for_file: use_build_context_synchronously

import 'package:admin_app/ui/core/routes/app_router_name.dart';
import 'package:admin_app/ui/cubit/generic_cubit.dart';
import 'package:admin_app/ui/widgets/layouts/generic_layout.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  late GenericCubit genericCubit;

  @override
  void initState() {
    super.initState();
    genericCubit = context.read<GenericCubit>();
    genericCubit.getStaff();
    genericCubit.getCategories();
    genericCubit.getToken();
  }

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      body: BlocListener<GenericCubit, GenericState>(
        // listenWhen: (previous, current) =>
        //     previous.staffStatus != current.staffStatus ||
        //     previous.categoriesStatus != current.categoriesStatus,
        listenWhen: (previous, current) =>
            previous.tokenStatus != current.tokenStatus,
        listener: (context, state) async {
          switch (state.tokenStatus) {
            case TokenStatus.noTokenExists:
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRouterName.login,
                (_) => false,
              );
              break;

            case TokenStatus.tokenExists:
              await context.read<GenericCubit>().getProfile().then((
                value,
              ) async {
                if (value) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRouterName.home,
                    (_) => false,
                  );
                } else {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRouterName.login,
                    (_) => false,
                  );
                }
              });
              break;

            default:
              break;
          }

          // if (state.staffStatus == StatusPage.complete &&
          //     state.categoriesStatus == StatusPage.complete) {

          // }
        },
        child: Center(child: Text('LOGO')),
      ),
    );
  }
}
