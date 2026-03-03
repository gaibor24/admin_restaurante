// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../themes/app_styles.dart';

class CustomRadioList<T> extends StatefulWidget {
  final List<T> options;
  final T? initialValue;
  final String? Function(T)? labelBuilder;
  final Color? Function(T)? colorBuilder;
  final void Function(T) onChanged;
  final Axis axis;
  final String title;

  const CustomRadioList({
    super.key,
    required this.options,
    required this.onChanged,
    this.colorBuilder,
    this.labelBuilder,
    this.initialValue,
    this.axis = Axis.vertical,
    this.title = '',
  });

  @override
  State<CustomRadioList<T>> createState() => _CustomRadioListState<T>();
}

class _CustomRadioListState<T> extends State<CustomRadioList<T>> {
  late T? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    final listTiles = widget.options.map((option) {
      final label = widget.labelBuilder?.call(option);
      final color = widget.colorBuilder?.call(option) ?? Colors.blueGrey;

      final radio = Radio<T>(
        value: option,
        groupValue: _selected,
        onChanged: (value) {
          if (value != null) {
            setState(() {
              _selected = value;
            });
            widget.onChanged(value);
          }
        },
      );

      final content = Container(
        width: widget.colorBuilder != null ? 42 : 0,
        height: widget.colorBuilder != null ? 42 : 0,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Center(child: radio),
      );

      if (label == null || label.isEmpty) {
        // Sin texto
        return widget.axis == Axis.horizontal
            ? Expanded(child: Center(child: content))
            : Center(child: content);
      } else {
        // Con texto
        return ListTile(
          leading: content,
          title: Text(label, style: TextsStyle(context).bodyMedium),
          onTap: () {
            setState(() {
              _selected = option;
            });
            widget.onChanged(option);
          },
        );
      }
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title.isNotEmpty) ...[
          Text(widget.title, style: TextsStyle(context).bodyLarge),
          const SizedBox(height: 10),
        ],
        widget.axis == Axis.vertical
            ? Column(children: listTiles)
            : Row(children: listTiles),
      ],
    );
  }
}
