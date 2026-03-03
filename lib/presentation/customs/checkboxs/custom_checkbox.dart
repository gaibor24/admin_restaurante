import 'package:flutter/material.dart';

import '../../themes/app_styles.dart';

class CustomCheckBox<T> extends StatefulWidget {
  final T? option;
  final bool initialValue;
  final String? title;
  final String Function(T)? labelBuilder;
  final void Function(bool) onChanged;
  final ListTileControlAffinity controlAffinity;

  const CustomCheckBox({
    super.key,
    this.option,
    this.labelBuilder,
    this.title,
    required this.onChanged,
    this.initialValue = false,
    this.controlAffinity = ListTileControlAffinity.leading,
  }) : assert(
         (option != null && labelBuilder != null) || (title != null),
         'Debe proporcionar title o (option + labelBuilder)',
       );

  @override
  State<CustomCheckBox<T>> createState() => _CustomCheckBoxState<T>();
}

class _CustomCheckBoxState<T> extends State<CustomCheckBox<T>> {
  late bool isSelected;

  @override
  void initState() {
    super.initState();
    isSelected = widget.initialValue;
  }

  void _handleChange(bool? value) {
    setState(() {
      isSelected = value ?? false;
    });
    widget.onChanged(isSelected);
  }

  @override
  Widget build(BuildContext context) {
    String label;

    if (widget.option != null && widget.labelBuilder != null) {
      label = widget.labelBuilder!(widget.option as T);
    } else {
      label = widget.title!;
    }

    return CheckboxListTile(
      value: isSelected,
      contentPadding: EdgeInsets.zero,
      controlAffinity: widget.controlAffinity,
      title: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextsStyle(context).bodyMedium,
      ),
      onChanged: _handleChange,
    );
  }
}
