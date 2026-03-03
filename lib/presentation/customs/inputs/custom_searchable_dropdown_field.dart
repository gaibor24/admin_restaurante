import 'package:flutter/material.dart';

import '../../colors/app_colors.dart';
import '../../themes/app_styles.dart';
import '../cards/custom_card.dart';
import 'custom_input.dart';

class SearchableDropdownField<T> extends StatefulWidget {
  final List<T> items;
  final T? selectedItem;
  final ValueChanged<T?> onChanged;
  final String Function(T item) displayStringForOption;
  final bool Function(T item, String query) filterFn;
  final String labelText;
  final String hintText;
  final Color? backgroundColor;
  final double elevation;

  const SearchableDropdownField({
    super.key,
    required this.items,
    required this.onChanged,
    required this.displayStringForOption,
    required this.filterFn,
    this.selectedItem,
    this.labelText = 'Selecciona una opción',
    this.hintText = 'Buscar...',
    this.backgroundColor,
    this.elevation = 5,
  });

  @override
  State<SearchableDropdownField<T>> createState() =>
      _SearchableDropdownFieldState<T>();
}

class _SearchableDropdownFieldState<T>
    extends State<SearchableDropdownField<T>> {
  final LayerLink _layerLink = LayerLink();
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  OverlayEntry? _overlayEntry;
  List<T> _filteredItems = [];
  T? _lastSelected;

  @override
  void initState() {
    super.initState();
    _filteredItems = widget.items;

    _lastSelected = widget.selectedItem;
    if (_lastSelected != null) {
      _controller.text = widget.displayStringForOption(_lastSelected as T);
    }

    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        _showOverlay();
      } else {
        _removeOverlay();
      }
    });

    _controller.addListener(() {
      final query = _controller.text;
      setState(() {
        _filteredItems = widget.items
            .where((item) => widget.filterFn(item, query))
            .toList();
        _overlayEntry?.markNeedsBuild();

        if (query.isEmpty) {
          widget.onChanged(null);
          _lastSelected = null;
        }
      });
    });
  }

  void _showOverlay() {
    _overlayEntry = _buildOverlay();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  OverlayEntry _buildOverlay() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    return OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 4),
          child: Material(
            color:
                widget.backgroundColor ??
                Theme.of(context).scaffoldBackgroundColor,
            elevation: widget.elevation,
            shadowColor: Theme.of(context).shadowColor,
            borderRadius: BorderRadius.circular(7),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 200),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _filteredItems.length,
                itemBuilder: (context, index) {
                  final item = _filteredItems[index];
                  final itemString = widget.displayStringForOption(item);
                  return CustomCard(
                    borderRadius: 0,
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 10,
                    ),
                    onTap: () {
                      _controller.text = itemString;
                      widget.onChanged(item);
                      _lastSelected = item;
                      _focusNode.unfocus();
                    },
                    child: Text(
                      itemString,
                      style: TextsStyle(context).bodyMedium,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: CustomInput(
        controller: _controller,
        focusNode: _focusNode,
        readOnly: false,
        labelText: widget.labelText,
        hintText: widget.hintText,
        borderColor: AppColors.grisBorder,
        suffixDynamic: Icons.arrow_drop_down,
        onCompleted: () {
          final item = widget.selectedItem;

          if (item != null) {
            _controller.text = widget.displayStringForOption(item);
            widget.onChanged(item);
            _lastSelected = item;
          } else {
            if (_lastSelected != null) {
              _controller.text = widget.displayStringForOption(
                _lastSelected as T,
              );

              widget.onChanged(_lastSelected);
            } else {
              _controller.clear();
              widget.onChanged(null);
            }
          }
        },
      ),
    );
  }
}
