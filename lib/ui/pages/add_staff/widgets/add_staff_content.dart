import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../presentation/presentation.dart';
import '../../../utils/media_utils.dart';
import '../cubit/add_staff_cubit.dart';

class AddStaffContent extends StatelessWidget {
  const AddStaffContent({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddStaffCubit>();
    final size = MediaQuery.of(context).size;

    return BlocBuilder<AddStaffCubit, AddStaffState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: ThemeConstants.paddingHorizontal(context),
            vertical: 20,
          ),
          child: Column(
            spacing: 20,
            children: [
              if (state.photo == null)
                CustomCard(
                  height: 150,
                  width: 150,
                  border: Border.all(color: AppColors.grisBorder),
                  child: Center(child: Icon(Icons.add)),
                  onTap: () async {
                    MediaUtils.getImageFromGallery(
                      context,
                      onGetImage: cubit.onChangeImage,
                    );
                  },
                ),

              if ((state.photo?.file?.path ?? '').isNotEmpty)
                CustomCard(
                  onTap: () async {
                    MediaUtils.getImageFromGallery(
                      context,
                      onGetImage: cubit.onChangeImage,
                    );
                  },
                  child: CustomImageCache(
                    width: 150,
                    height: 150,
                    url: state.photo?.file?.path ?? '',
                  ),
                ),

              CustomInput(
                hintText: 'Nombre',
                borderColor: AppColors.grisBorder,
                onChanged: cubit.onChangeFirstName,
              ),

              CustomInput(
                hintText: 'Apellidos',
                borderColor: AppColors.grisBorder,
                onChanged: cubit.onChangeLastName,
              ),

              CustomInput(
                hintText: 'Correo',
                borderColor: AppColors.grisBorder,
                keyboardType: TextInputType.emailAddress,
                onChanged: cubit.onChangeEmail,
              ),

              CustomInput(
                hintText: 'Telefono',
                keyboardType: TextInputType.number,
                borderColor: AppColors.grisBorder,
                isDecimal: true,
                onChanged: cubit.onChangePhone,
              ),

              CustomButton(
                width: size.width,
                value: 'Crear',
                onTap: cubit.addStaff,
              ),
            ],
          ),
        );
      },
    );
  }
}
