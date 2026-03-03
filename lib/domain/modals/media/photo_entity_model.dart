import 'dart:io';

import 'package:dio/dio.dart';

import 'enum_photo_type.dart';

class PhotoEntityModel {
  final String? id, created;
  final File? file;
  final EnumPhotoType? type;
  final String base64;

  PhotoEntityModel({
    this.id,
    this.created = "",
    this.file,
    this.type,
    this.base64 = '',
  });

  Future<Map<String, dynamic>> imageJson() async {
    String fileName = (file?.path ?? '').split('/').last;

    return {
      'url': await MultipartFile.fromFile(
        file?.path as String,
        filename: fileName,
      ),
      'image_type': type?.value,
    };
  }
}
