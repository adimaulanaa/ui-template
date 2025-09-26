import 'package:based_project/utils/media_colors.dart';
import 'package:flutter/material.dart';

class OptionsModel {
  final String code;
  final String name;

  OptionsModel({required this.code, required this.name});
}

class SelectOptions extends StatelessWidget {
  final String label;
  final OptionsModel? selectedOption;
  final List<OptionsModel> optiones;
  final ValueChanged<OptionsModel> onOptionSelected;
  final Color borderColor;

  const SelectOptions({
    super.key,
    this.label = 'Options',
    required this.selectedOption,
    required this.optiones,
    required this.onOptionSelected,
    this.borderColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    // Warna border sesuai ada/tidaknya value
    final Color enabledColor = selectedOption == null
        ? Colors.grey
        : borderColor.withValues(alpha: 0.5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label (opsional)
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: enabledColor),
            color: Colors.white,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<OptionsModel>(
              value: selectedOption,
              isExpanded: true,
              hint: Text(
                'Pilih Option',
                style: TextStyle(
                  color: selectedOption == null ? Colors.grey : Colors.black,
                ),
              ),
              icon: const Icon(Icons.arrow_drop_down), // panah bawah default
              items: optiones.map((option) {
                return DropdownMenuItem<OptionsModel>(
                  value: option,
                  child: Text(
                    option.code,
                    style: const TextStyle(fontSize: 14),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  onOptionSelected(value);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
