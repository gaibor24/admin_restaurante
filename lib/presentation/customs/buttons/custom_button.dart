// ignore_for_file: use_build_context_synchronously

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import '../../colors/colors.dart';
import '../../themes/app_styles.dart';
import '../modals/modals.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    this.onTap,
    this.value = 'Sin definir',
    this.icon,
    this.width,
    this.backgroundColor,
    this.textColor,
    this.borderSide,
    this.iconAlignment,
    this.heightButton = 50,
    this.radius = 22,
    this.isOnTap = true,
    this.elevation = 5,
    this.isVerifyConnection = true,
    this.isModal = false,
    this.onVerifiConnection,
    this.isLoading = false,
  });

  final VoidCallback? onTap;
  final String value;
  final IconData? icon;
  final double? width;
  final Color? backgroundColor;
  final Color? textColor;
  final BorderSide? borderSide;
  final IconAlignment? iconAlignment;
  final double heightButton;
  final double radius;
  final bool isOnTap;
  final double elevation;
  final bool isVerifyConnection;
  final bool isModal;
  final VoidCallback? onVerifiConnection;
  final bool isLoading;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  double get sizeIcon => 18;

  // VoidCallback? get onPressed {
  //   return widget.isOnTap ? widget.onTap : null;
  // }

  Color get backgroundButton {
    return widget.isOnTap
        ? (widget.backgroundColor ?? AppColors.primary)
        : AppColors.primary;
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
      return ElevatedButton(
        style: buttonStyle(context),
        clipBehavior: Clip.antiAlias,
        onPressed: handlePress,
        child: text(context),
      );
    } else {
      return ElevatedButton.icon(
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
    if (widget.isLoading) {
      return Center(
        child: SizedBox(
          width: widget.heightButton * 0.6,
          height: widget.heightButton * 0.6,
          child: const CircularProgressIndicator(color: Colors.black),
        ),
      );
    } else {
      return Text(
        widget.value,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextsStyle(
          context,
        ).button.copyWith(color: widget.textColor ?? Colors.black),
      );
    }
  }

  ButtonStyle buttonStyle(BuildContext context) {
    final theme = Theme.of(context);
    return ButtonStyle(
      side: WidgetStatePropertyAll(widget.borderSide),
      backgroundColor: WidgetStatePropertyAll(backgroundButton),
      surfaceTintColor: WidgetStatePropertyAll(backgroundButton),
      foregroundColor: WidgetStatePropertyAll(backgroundButton),
      overlayColor: WidgetStatePropertyAll(backgroundButton),
      elevation: WidgetStatePropertyAll(widget.elevation),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
      iconColor: WidgetStatePropertyAll(
        widget.textColor ?? theme.scaffoldBackgroundColor,
      ),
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
