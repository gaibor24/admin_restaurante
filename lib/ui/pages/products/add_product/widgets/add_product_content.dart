import 'package:admin_app/domain/modals/products/product_category_entity_model.dart';
import 'package:admin_app/presentation/presentation.dart';
import 'package:admin_app/ui/pages/products/add_product/cubit/add_product_cubit.dart';
import 'package:admin_app/ui/utils/media_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../cubit/generic_cubit.dart';

class AddProductContent extends StatelessWidget {
  const AddProductContent({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cubit = context.read<AddProductCubit>();

    return BlocBuilder<AddProductCubit, AddProductState>(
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
                onChanged: cubit.onChangeName,
              ),

              CustomInput(
                hintText: 'Precio',
                keyboardType: TextInputType.number,
                borderColor: AppColors.grisBorder,
                isDecimal: true,
                onChanged: cubit.onChangePrice,
              ),

              BlocBuilder<GenericCubit, GenericState>(
                builder: (_, stateGeneric) {
                  return SearchableDropdownField<ProductCategoryEntityModel>(
                    items: stateGeneric.categories,
                    labelText: 'Selecciona una categoria',
                    displayStringForOption: (item) => item.name,
                    elevation: 0,
                    selectedItem: state.category,
                    filterFn: (item, query) => item.name.contains(query),
                    onChanged: cubit.onChangeCategory,
                  );
                },
              ),

              CustomInput(
                hintText: 'Descripción',
                borderColor: AppColors.grisBorder,
                maxLines: 5,
                onChanged: cubit.onChangeDescription,
              ),

              CustomButton(
                width: size.width,
                value: 'Crear',
                onTap: cubit.addProduct,
              ),
            ],
          ),
        );
      },
    );
  }
}
