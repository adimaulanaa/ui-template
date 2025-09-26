import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:based_project/utils/media_colors.dart';

class NumberField extends StatefulWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final TextInputType? textInputType;
  final ValueChanged<String>? onChanged;
  final Color borderColor;
  final int? maxLength;

  const NumberField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.textInputType = TextInputType.number,
    this.onChanged,
    this.borderColor = AppColors.primary,
    this.maxLength,
  });

  @override
  State<NumberField> createState() => _NumberFieldState();
}

class _NumberFieldState extends State<NumberField> {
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

  @override
  Widget build(BuildContext context) {
    final Color enabledColor = widget.controller.text.isEmpty
        ? Colors.grey
        : widget.borderColor.withValues(alpha: 0.5);

    // formatters
    final List<TextInputFormatter> formatters = [
      FilteringTextInputFormatter.digitsOnly,
    ];
    if (widget.maxLength != null) {
      formatters.add(LengthLimitingTextInputFormatter(widget.maxLength));
    }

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
            maxLength: widget.maxLength,
            inputFormatters: formatters,
            onChanged: widget.onChanged,
            decoration: InputDecoration(
              counterText: '', // supaya tidak tampil counter default
              hintText: widget.hintText,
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
