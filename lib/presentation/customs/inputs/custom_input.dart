// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../presentation.dart';

class CustomInput extends StatefulWidget {
  const CustomInput({
    super.key,
    this.controller,
    this.focusNode,
    this.value,
    this.hintText = '',
    this.labelText,
    this.onChanged,
    this.onCompleted,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.readOnly = false,
    this.enabled = true,
    this.autoUnfocusOnBuild = false,
    this.borderColor,
    this.borderRadius = 16,
    this.prefixDynamic,
    this.suffixDynamic,
    this.suffixOnTap,
    this.iconSize = 18,
    this.iconColor,
    this.horizontalPadding = 10.0,
    this.verticalPadding = 12.0,
    this.hintStyle,
    this.style,
    this.labelStyle,
    this.maxLines = 1,
    this.minLines,
    this.autofocus = false,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.maxLength,
    this.showCounter = false,
    this.onTap,
    this.allowWhiteSpace = true,
    this.textAlign,
    this.validationType = InputValidationType.none,
    this.minLength,
    this.disableKeyboard,
    this.focusedBorderColor,
    this.backgroundColor,
    this.isDecimal = false,
    this.maxDecimals = 2,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? value;
  final String hintText;
  final String? labelText;
  final Function(String value, bool isValid)? onChanged;
  final VoidCallback? onCompleted;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool readOnly;
  final bool? disableKeyboard;
  final bool enabled;
  final bool autoUnfocusOnBuild;
  final Color? borderColor;
  final double borderRadius;
  final dynamic prefixDynamic;
  final dynamic suffixDynamic;
  final VoidCallback? suffixOnTap;
  final double iconSize;
  final Color? iconColor;
  final double horizontalPadding;
  final double verticalPadding;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final TextStyle? labelStyle;
  final int? maxLines;
  final int? minLines;
  final bool autofocus;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final int? maxLength;
  final bool showCounter;
  final VoidCallback? onTap;
  final bool allowWhiteSpace;
  final TextAlign? textAlign;
  final InputValidationType validationType;
  final int? minLength;
  final Color? focusedBorderColor;
  final Color? backgroundColor;
  final bool isDecimal;
  final int maxDecimals;

  List<TextInputFormatter> get getInputFormatters {
    // Caso: texto
    if (keyboardType != TextInputType.number &&
        keyboardType != TextInputType.phone) {
      return [
        if (!allowWhiteSpace) FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ];
    }

    // Caso: phone (+, dígitos, espacios, paréntesis, guiones)
    if (keyboardType == TextInputType.phone) {
      return [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-\(\)\s]')),
        if (!allowWhiteSpace) FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ];
    }
    // Caso: solo números enteros
    else if (!isDecimal) {
      return [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))];
    }
    // InputFormatters personalizados, si existen
    else if (inputFormatters != null) {
      return inputFormatters!;
    }
    // Caso: decimales sin permitir espacios
    else if (!allowWhiteSpace) {
      return [
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
        FilteringTextInputFormatter.allow(
          RegExp(r'^\d*\.?\d{0,' + (maxDecimals).toString() + r'}$'),
        ),
      ];
    }

    // Caso: decimales normal
    return [
      FilteringTextInputFormatter.allow(
        RegExp(r'^\d*\.?\d{0,' + (maxDecimals).toString() + r'}$'),
      ),
    ];
  }

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  late final TextEditingController _internalController;
  bool _isInternalController = false;
  bool _isObscured = false;
  late final FocusNode _effectiveFocusNode;

  @override
  void initState() {
    super.initState();
    _effectiveFocusNode = widget.focusNode ?? FocusNode();
    _isObscured = widget.obscureText;

    final cleanValue = widget.allowWhiteSpace
        ? widget.value ?? ''
        : (widget.value ?? '').replaceAll(' ', '');

    if (widget.controller != null) {
      _internalController = widget.controller!;
    } else {
      _internalController = TextEditingController(text: cleanValue);
      _isInternalController = true;
    }

    // Añadimos listener para actualizar la UI cuando cambia el texto
    _internalController.addListener(_onControllerChanged);
  }

  void _onControllerChanged() {
    // Rebuildear para actualizar mensaje de error (si aplica)
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant CustomInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isInternalController) {
      final updatedValue = widget.allowWhiteSpace
          ? widget.value ?? ''
          : (widget.value ?? '').replaceAll(' ', '');

      if (widget.value != oldWidget.value &&
          updatedValue != _internalController.text) {
        _internalController.text = updatedValue;
      }
    }

    // Si cambiaron los controllers (raro) re-ajustamos listener
    if (oldWidget.controller != widget.controller) {
      _internalController.removeListener(_onControllerChanged);
      _internalController.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    _internalController.removeListener(_onControllerChanged);
    if (_isInternalController) {
      _internalController.dispose();
    }
    if (widget.focusNode == null) {
      _effectiveFocusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = TextsStyle(context);
    Color colorError = Colors.red;

    if (widget.autoUnfocusOnBuild) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        FocusScope.of(context).unfocus();
      });
    }

    final defaultIconColor =
        widget.iconColor ?? Theme.of(context).textTheme.bodyMedium?.color;

    OutlineInputBorder _border(Color? color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide(color: color ?? Colors.transparent),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _internalController,
          focusNode: _effectiveFocusNode,
          onChanged: (str) {
            final value = str.trimRight();

            final isValid = widget.validationType.validate(
              value,
              minLength: widget.minLength,
            );
            widget.onChanged?.call(value, isValid == null);
          },
          validator: (value) => widget.validationType.validate(
            value ?? '',
            minLength: widget.minLength,
          ),
          obscureText: _isObscured,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          // showCursor: widget.disableKeyboard,
          readOnly: widget.readOnly || widget.onTap != null,
          showCursor: widget.disableKeyboard ?? true,
          enableInteractiveSelection: true,
          enabled: widget.enabled,
          style: widget.style ?? textStyle.bodyMedium,
          onFieldSubmitted: (_) => widget.onCompleted?.call(),
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          autofocus: widget.autofocus,
          textCapitalization: widget.keyboardType == TextInputType.name
              ? TextCapitalization.words
              : widget.textCapitalization,
          maxLength: widget.maxLength,
          onTap: widget.onTap,
          inputFormatters: widget.getInputFormatters,
          textAlign: widget.textAlign ?? TextAlign.left,
          decoration: InputDecoration(
            alignLabelWithHint: true,
            labelText: widget.labelText,
            hintText: widget.hintText,
            labelStyle: widget.labelStyle ?? textStyle.hint,
            hintStyle: widget.hintStyle ?? textStyle.hint,
            prefixIcon: _buildDynamicIcon(
              widget.prefixDynamic,
              defaultIconColor,
            ),
            border: _border(widget.borderColor),
            focusedBorder: _border(
              widget.focusedBorderColor ?? AppColors.primary,
            ),
            errorStyle: textStyle.bodySmall.copyWith(color: colorError),
            enabledBorder: _border(widget.borderColor),
            disabledBorder: _border(widget.borderColor),
            errorBorder: _border(colorError),
            focusedErrorBorder: _border(colorError),
            isDense: true,
            fillColor: widget.backgroundColor ?? Colors.transparent,
            filled: widget.backgroundColor != null,
            suffixIcon: widget.obscureText
                ? IconButton(
                    icon: Icon(
                      _isObscured ? Icons.visibility_off : Icons.visibility,
                      size: widget.iconSize,
                      color:
                          widget.iconColor ?? Theme.of(context).iconTheme.color,
                    ),
                    onPressed: () {
                      setState(() {
                        _isObscured = !_isObscured;
                      });
                    },
                  )
                : widget.suffixDynamic != null
                    ? GestureDetector(
                        onTap: widget.suffixOnTap,
                        child: _buildDynamicIcon(
                          widget.suffixDynamic,
                          defaultIconColor,
                        ),
                      )
                    : null,
            contentPadding: EdgeInsets.symmetric(
              horizontal: widget.horizontalPadding,
              vertical: widget.verticalPadding,
            ),
            counterText: widget.showCounter ? null : '',
          ),
        ),
      ],
    );
  }

  Widget? _buildDynamicIcon(dynamic data, Color? color) {
    if (data == null) return null;
    if (data is IconData) {
      return SizedBox(
        width: widget.iconSize,
        height: widget.iconSize,
        child: Center(
          child: Icon(data, size: widget.iconSize, color: color),
        ),
      );
    } else if (data is String) {
      return SizedBox(
        width: widget.iconSize,
        child: Center(
          child: CustomImageCache(
            url: data,
            height: widget.iconSize,
            width: widget.iconSize,
            fit: BoxFit.scaleDown,
            imageColor: color,
          ),
        ),
      );
    }
    return data;
  }
}
