import 'package:dio/dio.dart';

class ImageProfileRequest {
  final List photo;

  ImageProfileRequest({this.photo = const []});

  FormData toMap() {
    final result = <String, dynamic>{};

    if (photo.isNotEmpty) {
      result.addAll({'photo': photo[0]});
    }

    return FormData.fromMap(result);
  }
}
