import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

import '../../presentation.dart';

class LabelInput extends StatefulWidget {
  const LabelInput({
    super.key,
    this.title = '',
    this.hint = '',
    this.onChanged,
    this.onCompleted,
    this.icon,
    this.child,
    this.validationType,
    this.maxLines = 1,
    this.keyboardType,
    this.onChangedCountry,
    this.countryCode,
    this.obscureText = false,
    this.isDecimal = false,
    this.maxDecimals = 2,
    this.value,
    this.enabled = true,
  });

  final String title;
  final String hint;
  final Function(String value, bool isValid)? onChanged;
  final VoidCallback? onCompleted;
  final dynamic icon;
  final Widget? child;
  final InputValidationType? validationType;
  final int? maxLines;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool isDecimal;
  final int maxDecimals;
  final String? value;
  final bool enabled;

  /// Para seleccionar país
  final Function(Country country)? onChangedCountry;
  final String? countryCode;

  @override
  State<LabelInput> createState() => _LabelInputState();
}

class _LabelInputState extends State<LabelInput> {
  List<Country> listCountries = [];
  Country? initialCountry;

  @override
  void initState() {
    super.initState();
    listCountries = CountryService().getAll();
    initCountry();
  }

  void initCountry() {
    final raw = widget.countryCode?.trim();

    final normalized = raw?.replaceAll('+', '').toUpperCase();

    initialCountry = listCountries.firstWhere(
      (c) =>
          c.phoneCode == normalized ||
          c.countryCode.toUpperCase() == normalized,
      orElse: () => listCountries.first,
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title.isNotEmpty)
          Text(widget.title, style: TextsStyle(context).title),
        if (widget.hint.isNotEmpty || widget.onChanged != null)
          CustomInput(
            hintText: widget.hint,
            onChanged: widget.onChanged,
            onCompleted: widget.onCompleted,
            maxLines: widget.maxLines,
            backgroundColor: theme.cardColor,
            keyboardType: widget.keyboardType ?? TextInputType.name,
            validationType: widget.validationType ?? InputValidationType.none,
            suffixDynamic: widget.icon,
            obscureText: widget.obscureText,
            isDecimal: widget.isDecimal,
            maxDecimals: widget.maxDecimals,
            value: widget.value,
            enabled: widget.enabled,
          ),
        if (widget.child != null) widget.child!,
      ],
    );
  }
}
