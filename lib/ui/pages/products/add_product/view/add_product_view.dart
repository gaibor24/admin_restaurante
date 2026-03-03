import 'package:admin_app/presentation/presentation.dart';
import 'package:admin_app/ui/core/routes/app_router_name.dart';
import 'package:admin_app/ui/cubit/generic_cubit.dart';
import 'package:admin_app/ui/pages/products/add_product/cubit/add_product_cubit.dart';
import 'package:admin_app/ui/utils/response_utils.dart';
import 'package:admin_app/ui/widgets/layouts/generic_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/add_product_content.dart';

class AddProductView extends StatelessWidget {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      title: 'Nuevo producto',
      body: BlocProvider(
        create: (context) => AddProductCubit(RepositoryProvider.of(context)),
        child: BlocListener<AddProductCubit, AddProductState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) async {
            await ResponseUtils.response(
              context,
              status: state.status,
              titleMessage: 'Ocurrio un problema',
              textError: state.textError,
              onComplete: () async {
                context.read<GenericCubit>().getCategories();
                await ModalsUtils.genericModal(
                  context,
                  title: 'Producto agregado',
                  subtitle: 'El producto ha sido agregado correctamente.',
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
          child: AddProductContent(),
        ),
      ),
    );
  }
}
