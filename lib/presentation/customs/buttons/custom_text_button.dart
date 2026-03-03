// ignore_for_file: use_build_context_synchronously

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import '../../themes/app_styles.dart';
import '../customs.dart';

class CustomTextButton extends StatefulWidget {
  const CustomTextButton({
    super.key,
    this.onTap,
    this.value = 'Sin definir',
    this.icon,
    this.textColor,
    this.borderSide,
    this.iconAlignment,
    this.heightButton = 50,
    this.radius = 22,
    this.isOnTap = true,
    this.textStyle,
    this.isVerifyConnection = false,
    this.isModal = false,
    this.width,
  });

  final VoidCallback? onTap;
  final String value;
  final IconData? icon;
  final Color? textColor;
  final BorderSide? borderSide;
  final IconAlignment? iconAlignment;
  final double heightButton;
  final double radius;
  final bool isOnTap;
  final TextStyle? textStyle;
  final bool isVerifyConnection;
  final bool isModal;
  final double? width;

  @override
  State<CustomTextButton> createState() => _CustomTextButtonState();
}

class _CustomTextButtonState extends State<CustomTextButton> {
  double get sizeIcon => 18;

  VoidCallback? get onPressed {
    return widget.isOnTap ? widget.onTap : null;
  }

  /// Maneja la acción del botón con verificación opcional de conexión.
  void handlePress() async {
    if (!widget.isOnTap) return;

    if (widget.isVerifyConnection) {
      if (widget.isModal) {
        // Navigator.pop(context);
      }

      final connectivityResults = await Connectivity().checkConnectivity();
      final hasNetwork = connectivityResults.any(
        (r) => r != ConnectivityResult.none,
      );

      if (!hasNetwork) {
        onConnection(context);
        return;
      }
    }

    widget.onTap?.call();
  }

  /// Modal genérico para error de conexión.
  void onConnection(BuildContext context) async {
    await ModalsUtils.genericModal(
      context,
      image: 'assets/images/not_wifi.svg',
      imageColor: Colors.red,
      title: 'Error de conexión',
      subtitle:
          'No pudimos conectar con el servidor. Verifica tu conexión a internet e inténtalo nuevamente en unos minutos.',
      showCancelButton: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.icon == null) {
      return TextButton(
        style: buttonStyle(context),
        clipBehavior: Clip.antiAlias,
        onPressed: handlePress,
        child: text(context),
      );
    } else {
      return TextButton.icon(
        style: buttonStyle(context),
        iconAlignment: widget.iconAlignment ?? IconAlignment.start,
        clipBehavior: Clip.antiAlias,
        onPressed: handlePress,
        icon: Icon(widget.icon, size: sizeIcon),
        label: text(context),
      );
    }
  }

  Widget text(BuildContext context) {
    return Text(
      widget.value,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: widget.textStyle ??
          TextsStyle(context).button.copyWith(color: widget.textColor),
    );
  }

  ButtonStyle buttonStyle(BuildContext context) {
    final theme = Theme.of(context);
    return ButtonStyle(
      side: WidgetStatePropertyAll(widget.borderSide),
      // backgroundColor: WidgetStatePropertyAll(backgroundButton),
      // surfaceTintColor: WidgetStatePropertyAll(backgroundButton),
      // foregroundColor: WidgetStatePropertyAll(backgroundButton),
      // overlayColor: WidgetStatePropertyAll(backgroundButton),
      elevation: const WidgetStatePropertyAll(0),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
      iconColor: WidgetStatePropertyAll(widget.textColor),
      animationDuration: const Duration(milliseconds: 500),
      shadowColor: WidgetStatePropertyAll(theme.shadowColor),
      iconSize: WidgetStatePropertyAll(sizeIcon),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 15),
      ),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      fixedSize: WidgetStatePropertyAll(
        widget.width != null
            ? Size(widget.width!, widget.heightButton)
            : Size.fromHeight(widget.heightButton),
      ),
    );
  }
}
