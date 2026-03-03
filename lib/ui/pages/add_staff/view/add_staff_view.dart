import 'package:admin_app/ui/cubit/generic_cubit.dart';
import 'package:admin_app/ui/pages/add_staff/cubit/add_staff_cubit.dart';
import 'package:admin_app/ui/utils/response_utils.dart';
import 'package:admin_app/ui/widgets/layouts/generic_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../presentation/presentation.dart';
import '../../../core/routes/app_router_name.dart';
import '../widgets/add_staff_content.dart';

class AddStaffView extends StatelessWidget {
  const AddStaffView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      title: 'Nuevo mesero',
      body: BlocProvider(
        create: (context) => AddStaffCubit(RepositoryProvider.of(context)),
        child: BlocListener<AddStaffCubit, AddStaffState>(
          listener: (context, state) async {
            await ResponseUtils.response(
              context,
              status: state.status,
              titleMessage: 'Ocurrio un problema',
              textError: state.textError,
              onComplete: () async {
                context.read<GenericCubit>().getStaff();
                await ModalsUtils.genericModal(
                  context,
                  title: 'Nuevo miembro del personal',
                  subtitle:
                      'El nuevo miembro del personal ha sido agregado correctamente.',
                  showCancelButton: false,
                  onAccept: () {
                    Navigator.popUntil(
                      context,
                      ModalRoute.withName(AppRouterName.home),
                    );
                  },
                );
              },
            );
          },
          child: AddStaffContent(),
        ),
      ),
    );
  }
}
