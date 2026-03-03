// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// Define la intensidad del shadow del [CustomCard].
enum CardShadowType {
  none, // Sin sombra
  low, // Sombra suave
  medium, // Sombra media
  high, // Sombra marcada
  ultra, // Sombra muy intensa (resalta más)
}

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    this.width,
    this.height,
    this.onTap,
    this.backgroundColor,
    this.child,
    this.padding,
    this.margin,
    this.borderRadius = 22,
    this.border,
    this.shadowType = CardShadowType.none,
    this.radius,
    this.isSplashColor = true,
    this.tooltip,
    this.clipBehavior = Clip.antiAlias,
    this.boxShadow = const [],
    this.gradient,
    this.isCircle = false,
  });

  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Widget? child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double borderRadius;
  final Border? border;
  final CardShadowType shadowType;
  final BorderRadius? radius;
  final bool isSplashColor;
  final Clip clipBehavior;
  final List<BoxShadow> boxShadow;
  final Gradient? gradient;
  final bool isCircle;

  /// Texto opcional que se mostrará como tooltip (al mantener presionado o al pasar el mouse)
  final String? tooltip;

  Color backgroundColorCard(ThemeData theme) {
    if (shadowType != CardShadowType.none) {
      return backgroundColor ?? theme.cardColor;
    }
    return backgroundColor ?? Colors.transparent;
  }

  BorderRadius? get getRadius {
    if (isCircle) return null;
    return radius ?? BorderRadius.circular(borderRadius);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color splashColor = isSplashColor
        ? (isDark ? Colors.white12 : Colors.black12)
        : Colors.transparent;

    final List<BoxShadow> shadows = _getShadows(shadowType, isDark);

    final content = Container(
      width: width,
      height: height,
      clipBehavior: clipBehavior,
      margin: margin ?? EdgeInsets.zero,
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: gradient != null ? null : backgroundColorCard(theme),
        borderRadius: getRadius,
        border: border,
        boxShadow: shadows,
        gradient: gradient,
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: Material(
        color: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        type: MaterialType.card,
        animateColor: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius ?? BorderRadius.circular(borderRadius),
          splashColor: splashColor,
          highlightColor: splashColor,
          focusColor: splashColor,
          child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
        ),
      ),
    );

    // Si hay tooltip, lo envolvemos en Tooltip
    return tooltip != null
        ? Tooltip(
            message: tooltip!,
            waitDuration: const Duration(milliseconds: 500),
            showDuration: const Duration(seconds: 2),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(8),
            ),
            textStyle: const TextStyle(color: Colors.white),
            child: content,
          )
        : content;
  }

  /// Retorna la configuración de sombra según el tipo seleccionado.
  List<BoxShadow> _getShadows(CardShadowType type, bool isDark) {
    if (boxShadow.isNotEmpty) {
      return boxShadow;
    } else {
      switch (type) {
        case CardShadowType.low:
          return [
            BoxShadow(
              color: isDark
                  ? Colors.white.withOpacity(0.04)
                  : Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ];
        case CardShadowType.medium:
          return [
            BoxShadow(
              color: isDark
                  ? Colors.white.withOpacity(0.07)
                  : Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ];
        case CardShadowType.high:
          return [
            BoxShadow(
              color: isDark
                  ? Colors.white.withOpacity(0.12)
                  : Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ];
        case CardShadowType.ultra:
          return [
            BoxShadow(
              color: isDark
                  ? Colors.white.withOpacity(0.16)
                  : Colors.black.withOpacity(0.22),
              blurRadius: 18,
              offset: const Offset(0, 5),
            ),
          ];
        case CardShadowType.none:
          return [];
      }
    }
  }
}
