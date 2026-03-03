import 'package:admin_app/domain/modals/media/media.dart';
import 'package:dio/dio.dart';

class AddProductRequest {
  final String name;
  final String description;
  final PhotoEntityModel? photo;
  final double price;
  final String category;

  AddProductRequest({
    required this.name,
    required this.description,
    this.photo,
    required this.price,
    required this.category,
  });

  Future<FormData> toMap() async {
    final result = <String, dynamic>{};

    if (photo != null && photo!.file != null) {
      final filePath = photo!.file?.path ?? '';
      final image = await MultipartFile.fromFile(
        filePath,
        filename: 'image_url.jpg',
      );

      result['image_url'] = image;
    }

    result['name'] = name;
    result['description'] = description;
    result['price'] = price;
    result['category'] = category;

    return FormData.fromMap(result);
  }
}
