import 'package:admin_app/presentation/presentation.dart';
import 'package:admin_app/ui/pages/home/widgets/home_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/generic_cubit.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericCubit, GenericState>(
      builder: (context, state) {
        switch (state.ordersStatus) {
          case StatusPage.loading:
            return Center(child: CircularProgressIndicator());

          case StatusPage.error:
            return Center(child: Text('Ocurrio un error'));

          case StatusPage.complete:
            return ListView.separated(
              itemCount: state.orders.length,
              padding: EdgeInsets.symmetric(vertical: 20),
              separatorBuilder: (context, index) => SizedBox(height: 15),
              itemBuilder: (context, index) {
                return HomeItem(item: state.orders[index]);
              },
            );

          default:
            return Container();
        }
      },
    );
  }
}
