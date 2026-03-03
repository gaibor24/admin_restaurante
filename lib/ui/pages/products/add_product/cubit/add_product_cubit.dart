import 'package:admin_app/domain/modals/media/media.dart';
import 'package:admin_app/domain/modals/products/product_category_entity_model.dart';
import 'package:admin_app/domain/repositories/products_repository.dart';
import 'package:admin_app/presentation/status/status.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit(this.productsRepository) : super(AddProductState());

  final ProductsRepository productsRepository;

  void onChangeName(String value, bool isValid) {
    emit(state.copyWith(name: value));
  }

  void onChangePrice(String value, bool isValid) {
    emit(state.copyWith(price: value));
  }

  void onChangeDescription(String value, bool isValid) {
    emit(state.copyWith(description: value));
  }

  void onChangeCategory(ProductCategoryEntityModel? value) {
    if (value != null) {
      emit(state.copyWith(category: value));
    }
  }

  void onChangeImage(PhotoEntityModel photo) {
    emit(state.copyWith(photo: photo));
  }

  void addProduct() async {
    emit(state.copyWith(status: StatusPage.loading));

    final message = _textError();

    if (message.isNotEmpty) {
      emit(state.copyWith(status: StatusPage.error, textError: message));
      return;
    }

    final response = await productsRepository.addProduct(
      name: state.name,
      price: double.tryParse(state.price) ?? 0,
      category: state.category?.categoryId ?? '',
      description: state.description,
      image: state.photo!,
    );

    response.fold(
      (l) {
        emit(state.copyWith(status: StatusPage.error, textError: l.message));
      },
      (r) {
        emit(state.copyWith(status: StatusPage.complete));
      },
    );
  }

  String _textError() {
    if (state.name.trim().isEmpty) {
      return "El nombre es obligatorio";
    }

    if (state.price.trim().isEmpty) {
      return "El precio es obligatorio";
    }

    if (double.tryParse(state.price) == null) {
      return "El precio no es válido";
    }

    if (state.description.trim().isEmpty) {
      return "La descripción es obligatoria";
    }

    if (state.category == null) {
      return "Debes seleccionar una categoría";
    }

    if (state.photo == null || state.photo!.file == null) {
      return "Debes agregar una imagen";
    }

    return '';
  }
}
