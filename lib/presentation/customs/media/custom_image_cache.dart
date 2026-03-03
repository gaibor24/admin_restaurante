import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../themes/app_styles.dart';

class CustomImageCache extends StatelessWidget {
  const CustomImageCache({
    super.key,
    this.url = '',
    this.fit = BoxFit.cover,
    this.imageDefault = '',
    this.imageColor,
    this.height,
    this.width,
  });

  final String url;
  final BoxFit fit;
  final String imageDefault;
  final Color? imageColor;
  final double? height;
  final double? width;

  static final CacheManager _customCacheManager = CacheManager(
    Config(
      'customCacheKey',
      stalePeriod: const Duration(days: 7), // Guarda imágenes por 7 días
      maxNrOfCacheObjects: 100, // Máximo de imágenes en caché
    ),
  );

  bool get isValidUrl {
    final urlRegex = RegExp(
      r'^(https?:\/\/)?[\w-]+(\.[\w-]+)+([\w.,@?^=%&:/~+#-]*[\w@?^=%&/~+#-])?',
    );
    if (url.isEmpty) return false;
    return urlRegex.hasMatch(url);
  }

  bool get isSvgUrl {
    RegExp regex = RegExp(r'\.svg$', caseSensitive: false);
    if (url.isEmpty) return false;
    return regex.hasMatch(url);
  }

  bool get isLocalFile {
    if (url.isEmpty) return false;
    // Detecta rutas tipo "/data/user/0/.../image.jpg" o "file://..."
    return File(url).existsSync() || url.startsWith('file://');
  }

  @override
  Widget build(BuildContext context) {
    // 🟢 Imagen desde URL remota
    if (isValidUrl) {
      return CachedNetworkImage(
        imageUrl: url,
        cacheManager: _customCacheManager,
        filterQuality: FilterQuality.medium,
        fit: fit,
        width: width,
        height: height,
        placeholder: (context, url) => Center(
          child: LoadingAnimationWidget.fourRotatingDots(
            color: Colors.blue,
            size: 18,
          ),
        ),
        errorWidget: (context, url, error) =>
            const Center(child: Icon(Icons.error, color: Colors.red, size: 18)),
      );
    }
    // 🟣 Imagen SVG (asset local)
    else if (isSvgUrl) {
      return SvgPicture.asset(
        url,
        fit: fit,
        width: width,
        height: height,
        semanticsLabel: 'SVG image',
        colorFilter: imageColor != null
            ? ColorFilter.mode(imageColor!, BlendMode.srcIn)
            : null,
      );
    }
    // 🟡 Imagen desde archivo local
    else if (isLocalFile) {
      try {
        final file = url.startsWith('file://')
            ? File(Uri.parse(url).path)
            : File(url);
        return Image.file(
          file,
          fit: fit,
          width: width,
          height: height,
          color: imageColor,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, color: Colors.red),
        );
      } catch (e) {
        return const Icon(Icons.error, color: Colors.red);
      }
    }
    // 🟠 Imagen desde assets
    else if (url.isNotEmpty) {
      return Image.asset(
        url,
        fit: fit,
        color: imageColor,
        width: width,
        height: height,
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.broken_image, color: Colors.red),
      );
    }
    // 🔵 Imagen por defecto / texto
    else {
      return Center(
        child: Text('Sin imagen', style: TextsStyle(context).bodySmall),
      );
    }
  }
}
