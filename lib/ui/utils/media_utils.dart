import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/modals/media/enum_photo_type.dart';
import '../../domain/modals/media/photo_entity_model.dart';
import 'media_extension.dart';
import 'snackbar_utils.dart';

class MediaUtils {
  static Future<void> getImageFromGallery(
    BuildContext context, {
    required Function(PhotoEntityModel value) onGetImage,
    List<MediaExtension> allowedExtensions = const [
      MediaExtension.jpg,
      MediaExtension.jpeg,
      MediaExtension.png,
      MediaExtension.gif,
      MediaExtension.tif,
      MediaExtension.bmp,
    ],
  }) async {
    final ImagePicker picker = ImagePicker();

    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) {
        if (context.mounted) {}
        return;
      }

      final extension = pickedFile.path.split('.').last.toLowerCase();
      final allowedExtensionValues = allowedExtensions
          .map((e) => e.toValue().toLowerCase())
          .toSet();

      if (allowedExtensionValues.contains(extension)) {
        final file = File(pickedFile.path);
        final photo = PhotoEntityModel(
          file: file,
          type: EnumPhotoType.gallery,
          id: DateTime.now().toIso8601String(),
        );
        onGetImage(photo);
      } else if (context.mounted) {
        SnackBarUtils.snackBarGeneric(
          context,
          title: '',
          value: 'File extension not allowed.',
        );
      }
    } catch (e) {
      if (context.mounted) {
        SnackBarUtils.snackBarGeneric(
          context,
          title: '',
          value: 'Error selecting image: ${e.toString()}',
        );
      }
    }
  }
}
