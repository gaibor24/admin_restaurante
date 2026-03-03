import 'package:admin_app/domain/modals/media/media.dart';
import 'package:dio/dio.dart';

class AddStaffRequest {
  final String email;
  final String firstName;
  final String lastName;
  final String phone;
  final PhotoEntityModel? photo;

  AddStaffRequest({
    required this.email,
    required this.firstName,
    required this.lastName,
    this.photo,
    required this.phone,
  });

  Future<FormData> createMap() async {
    final result = <String, dynamic>{};

    if (photo != null && photo!.file != null) {
      final filePath = photo!.file?.path ?? '';
      final image = await MultipartFile.fromFile(
        filePath,
        filename: 'profile_image.jpg',
      );

      result['profile_image'] = image;
    }

    result['email'] = email;
    result['first_name'] = firstName;
    result['last_name'] = lastName;
    result['phone'] = phone;

    return FormData.fromMap(result);
  }
}
