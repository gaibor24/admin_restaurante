// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'custom_input.dart'; // Importamos nuestro CustomInput

class CustomSearchInput extends StatelessWidget {
  const CustomSearchInput({
    super.key,
    this.controller,
    this.hintText = 'Search...',
    this.labelText,
    this.onChanged,
    this.onSearch,
    this.onClear,
    this.borderColor,
    this.borderRadius = 7.0,
    this.iconColor,
    this.horizontalPadding = 10.0,
    this.verticalPadding = 12.0,
    this.style,
    this.hintStyle,
    this.readOnly = false,
    this.enabled = true,
    this.autoUnfocusOnBuild = false,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final String hintText;
  final String? labelText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSearch;
  final VoidCallback? onClear;
  final Color? borderColor;
  final double borderRadius;
  final Color? iconColor;
  final double horizontalPadding;
  final double verticalPadding;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final bool readOnly;
  final bool enabled;
  final bool autoUnfocusOnBuild;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return CustomInput(
      controller: controller,
      hintText: hintText,
      labelText: labelText,
      onChanged: (value, _) {
        onChanged?.call(value);
      },
      onCompleted: onSearch,
      borderColor: borderColor,
      borderRadius: borderRadius,
      iconColor: iconColor,
      horizontalPadding: horizontalPadding,
      verticalPadding: verticalPadding,
      style: style,
      hintStyle: hintStyle,
      readOnly: readOnly,
      enabled: enabled,
      autoUnfocusOnBuild: autoUnfocusOnBuild,
      autofocus: autofocus,
      prefixDynamic: Icons.search,
      suffixDynamic:
          (controller != null && controller!.text.isNotEmpty)
              ? Icons.close
              : null,
      suffixOnTap: () {
        if (controller != null) {
          controller!.clear();
          onClear?.call();
          onChanged?.call('');
        }
      },
    );
  }
}
