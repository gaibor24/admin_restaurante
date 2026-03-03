import 'package:flutter/material.dart';

import '../../themes/app_styles.dart';
import '../cards/custom_card.dart';
import '../media/custom_image_cache.dart';

class CustomDropdown<T> extends StatefulWidget {
  final List<T> items;
  final T? initialValue;
  final String Function(T) labelBuilder;
  final void Function(T?)? onChange;
  final double borderRadius;
  final Color? iconColor;
  final TextStyle? textStyle;
  final dynamic icon;
  final String hint;
  final Color? backgroundColor;
  final Color? borderColor;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.initialValue,
    required this.labelBuilder,
    this.onChange,
    this.borderRadius = 22,
    this.iconColor,
    this.textStyle,
    this.icon,
    this.hint = '----',
    this.backgroundColor,
    this.borderColor,
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  T? selectedValue;

  @override
  void initState() {
    super.initState();
    _updateSelectedValue();
  }

  @override
  void didUpdateWidget(covariant CustomDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateSelectedValue();
  }

  void _updateSelectedValue() {
    // Solo actualiza si initialValue está en items
    if (widget.initialValue != null &&
        widget.items.contains(widget.initialValue)) {
      selectedValue = widget.initialValue;
    } else {
      selectedValue = null;
    }
  }

  Widget? get icon {
    try {
      if (widget.icon is String) {
        return CustomImageCache(url: widget.icon);
      } else if (widget.icon is IconData) {
        return Icon(widget.icon, color: widget.iconColor);
      } else {
        return null;
      }
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = TextsStyle(context);

    return CustomCard(
      backgroundColor: widget.backgroundColor ?? Theme.of(context).cardColor,
      border: Border.all(color: widget.borderColor ?? Colors.transparent),
      borderRadius: widget.borderRadius,
      child: DropdownButtonFormField<T>(
        isExpanded: true,
        initialValue: selectedValue,
        elevation: 5,
        icon: icon,
        alignment: Alignment.center,
        style: widget.textStyle ?? textTheme.bodyMedium,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        hint: Text(
          widget.hint,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextsStyle(context).hint,
        ),
        onChanged: (value) {
          setState(() {
            selectedValue = value;
          });
          if (widget.onChange != null) widget.onChange!(value);
        },
        decoration: _inputDecoration(),
        selectedItemBuilder: (context) {
          return widget.items.map((e) {
            return Center(
              child: Text(
                widget.labelBuilder(e),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: widget.textStyle ?? textTheme.bodyMedium,
              ),
            );
          }).toList();
        },
        items: widget.items.map<DropdownMenuItem<T>>((value) {
          return DropdownMenuItem<T>(
            value: value,
            alignment: Alignment.center,
            child: Center(child: Text(widget.labelBuilder(value))),
          );
        }).toList(),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        borderSide: BorderSide(color: widget.borderColor ?? Colors.transparent),
      ),
      errorBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      alignLabelWithHint: true,
      floatingLabelAlignment: FloatingLabelAlignment.center,
      contentPadding: const EdgeInsets.symmetric(horizontal: 7),
    );
  }
}



/* import 'package:flutter/material.dart';

import '../../themes/texts_style.dart';
import '../cards/custom_card.dart';
import '../media/custom_image_cache.dart';

// Widget genérico de Dropdown
class CustomDropdown<T> extends StatefulWidget {
  final List<T> items;
  final T initialValue;
  final String Function(T) labelBuilder;
  final void Function(T?)? onChange;
  final double borderRadius;
  final Color? iconColor;
  final TextStyle? textStyle;
  final dynamic icon;
  final String hint;
  final Color? backgroundColor;
  final Color? borderColor;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.initialValue,
    required this.labelBuilder,
    this.onChange,
    this.borderRadius = 7,
    this.iconColor,
    this.textStyle,
    this.icon,
    this.hint = '----',
    this.backgroundColor,
    this.borderColor,
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  late T selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

  Widget? get icon {
    try {
      if (widget.icon is String) {
        return CustomImageCache(url: widget.icon);
      } else if (widget.icon is IconData) {
        return Icon(widget.icon);
      } else {
        return null;
      }
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = TextsStyle(context);

    return CustomCard(
      backgroundColor: widget.backgroundColor ?? Theme.of(context).cardColor,
      border: Border.all(color: widget.borderColor ?? Colors.transparent),
      child: DropdownButtonFormField<T>(
        isExpanded: true,
        value: selectedValue,
        elevation: 5,
        icon: icon,
        alignment: Alignment.center,
        style: widget.textStyle ?? textTheme.bodyMedium,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        hint: Text(
          '---  ${widget.hint}  ---',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextsStyle(context).hint,
        ),
        onChanged: (value) {
          if (value != null) {
            setState(() {
              selectedValue = value;
            });
            if (widget.onChange != null) widget.onChange!(value);
          }
        },
        decoration: _inputDecoration(),
        selectedItemBuilder: (context) {
          return widget.items.map((e) {
            return Center(
              child: Text(
                widget.labelBuilder(e),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: widget.textStyle ?? textTheme.bodyMedium,
              ),
            );
          }).toList();
        },
        items:
            widget.items.map<DropdownMenuItem<T>>((value) {
              return DropdownMenuItem<T>(
                value: value,
                alignment: Alignment.center,
                child: Center(child: Text(widget.labelBuilder(value))),
              );
            }).toList(),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        borderSide: BorderSide(color: widget.borderColor ?? Colors.transparent),
      ),
      errorBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      alignLabelWithHint: true,
      floatingLabelAlignment: FloatingLabelAlignment.center,
      contentPadding: const EdgeInsets.symmetric(horizontal: 7),
    );
  }
}
 */