import 'package:flutter/material.dart';

import '../../presentation.dart';

class GenericModal extends StatelessWidget {
  const GenericModal({
    super.key,
    this.image = '',
    this.title = '',
    this.subtitle = '',
    this.onAccept,
    this.imageColor,
    this.valueAccept,
    this.showCancelButton = true,
    this.isVerifyConnection = false,
    this.child,
  });

  final String image;
  final String title;
  final String subtitle;
  final String? valueAccept;
  final VoidCallback? onAccept;
  final bool showCancelButton;
  final Color? imageColor;
  final bool isVerifyConnection;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final texts = TextsStyle(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 24,
      children: [
        // Imagen o ícono
        if (image.isNotEmpty)
          SizedBox(
            height: size.width * 0.25,
            child: CustomImageCache(
              url: image,
              height: size.width * 0.25,
              imageColor: imageColor,
              fit: BoxFit.fitHeight,
            ),
          ),

        // Título y descripción
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            spacing: 10,
            children: [
              if (title.isNotEmpty)
                Text(
                  title,
                  style: texts.titleMedium,
                  textAlign: TextAlign.center,
                ),
              if (subtitle.isNotEmpty)
                Text(
                  subtitle,
                  style: texts.bodyMedium.copyWith(
                    color: AppColors.grey,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
        ),

        if (child != null) child!,

        // Botones de acción
        Column(
          spacing: 12,
          children: [
            CustomButton(
              isVerifyConnection: isVerifyConnection,
              isModal: true,
              width: size.width * 0.7,
              value: valueAccept ?? 'Aceptar',
              onTap: () {
                Navigator.pop(context);
                onAccept?.call();
              },
            ),
            if (showCancelButton)
              CustomTextButton(
                value: 'Cancelar',
                onTap: () => Navigator.pop(context),
              ),
          ],
        ),
      ],
    );
  }
}
