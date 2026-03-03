import 'package:admin_app/presentation/presentation.dart';
import 'package:admin_app/ui/cubit/generic_cubit.dart';
import 'package:admin_app/ui/pages/staff/available_staff/widgets/available_staff_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AvailableStaffContent extends StatelessWidget {
  const AvailableStaffContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericCubit, GenericState>(
      builder: (context, state) {
        switch (state.staffStatus) {
          case StatusPage.loading:
            return Center(child: CircularProgressIndicator());

          case StatusPage.error:
            return Center(child: Text('Ocurrio un error'));

          case StatusPage.complete:
            return GridView.builder(
              itemCount: state.staff.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.9,
              ),
              padding: EdgeInsets.all(15),
              itemBuilder: (context, index) {
                return AvailableStaffItem(item: state.staff[index]);
              },
            );

          default:
            return Container();
        }
      },
    );
  }
}
