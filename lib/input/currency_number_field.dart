import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:based_project/utils/media_colors.dart';

class CurrencyField extends StatefulWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final Color borderColor;

  const CurrencyField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.onChanged,
    this.borderColor = AppColors.primary,
  });

  @override
  State<CurrencyField> createState() => _CurrencyFieldState();
}

class _CurrencyFieldState extends State<CurrencyField> {
  final NumberFormat _formatter =
      NumberFormat.currency(locale: 'id_ID', symbol: '', decimalDigits: 0);

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    widget.controller.removeListener(_refresh);
    super.dispose();
  }

  String _formatCurrency(String value) {
    if (value.isEmpty) return '';
    // remove non-digit
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    final number = int.parse(digits.isEmpty ? '0' : digits);
    return _formatter.format(number);
  }

  @override
  Widget build(BuildContext context) {
    final Color enabledColor = widget.controller.text.isEmpty
        ? Colors.grey
        : widget.borderColor.withValues(alpha: 0.5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            widget.label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 56,
          child: TextField(
            controller: widget.controller,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(15),
            ],
            onChanged: (val) {
              // format currency
              final newText = _formatCurrency(val);
              // update controller
              widget.controller.value = TextEditingValue(
                text: newText,
                selection:
                    TextSelection.collapsed(offset: newText.length),
              );
              if (widget.onChanged != null) widget.onChanged!(newText);
            },
            decoration: InputDecoration(
              hintText: widget.hintText,
              prefixText: 'Rp ',
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: enabledColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: widget.borderColor,
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
