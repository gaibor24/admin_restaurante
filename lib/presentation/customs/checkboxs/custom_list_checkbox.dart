import 'package:flutter/material.dart';

import '../../themes/app_styles.dart';

class CustomCheckBoxList<T> extends StatefulWidget {
  final List<T> options;
  final List<T> initialSelected;
  final String Function(T) labelBuilder;
  final void Function(List<T>) onChanged;
  final String? title;

  const CustomCheckBoxList({
    super.key,
    required this.options,
    required this.labelBuilder,
    required this.onChanged,
    this.initialSelected = const [],
    this.title,
  });

  @override
  State<CustomCheckBoxList<T>> createState() => _CustomCheckBoxListState<T>();
}

class _CustomCheckBoxListState<T> extends State<CustomCheckBoxList<T>> {
  late Set<T> _selected;

  @override
  void initState() {
    super.initState();
    _selected = {...widget.initialSelected};
  }

  void _onItemChanged(bool? value, T option) {
    setState(() {
      if (value == true) {
        _selected.add(option);
      } else {
        _selected.remove(option);
      }
    });
    widget.onChanged(_selected.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              widget.title!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ...widget.options.map((option) {
          return CheckboxListTile(
            value: _selected.contains(option),
            title: Text(
              widget.labelBuilder(option),
              style: TextsStyle(context).bodyMedium,
            ),
            onChanged: (value) => _onItemChanged(value, option),
          );
        }),
      ],
    );
  }
}
