// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'add_product_cubit.dart';

class AddProductState extends Equatable {
  const AddProductState({
    this.status = StatusPage.initial,
    this.name = '',
    this.price = '',
    this.description = '',
    this.category,
    this.photo,
    this.textError = '',
  });

  final StatusPage status;
  final String name;
  final String price;
  final String description;
  final ProductCategoryEntityModel? category;
  final PhotoEntityModel? photo;

  final String textError;

  @override
  List<Object?> get props => [
    status,
    textError,
    name,
    price,
    description,
    category,
    photo,
  ];

  AddProductState copyWith({
    StatusPage? status,
    String? name,
    String? price,
    String? description,
    ProductCategoryEntityModel? category,
    PhotoEntityModel? photo,
    String? textError,
  }) {
    return AddProductState(
      status: status ?? this.status,
      name: name ?? this.name,
      price: price ?? this.price,
      description: description ?? this.description,
      category: category ?? this.category,
      photo: photo ?? this.photo,
      textError: textError ?? this.textError,
    );
  }
}
