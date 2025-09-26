import 'package:flutter/material.dart';
import 'package:based_project/utils/media_colors.dart';

class CheckboxField extends StatelessWidget {
  final String label; // Label di atas (optional)
  final String title; // Teks di samping checkbox
  final bool value;
  final ValueChanged<bool?> onChanged;
  final Color activeColor;

  const CheckboxField({
    super.key,
    required this.label,
    required this.title,
    required this.value,
    required this.onChanged,
    this.activeColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
        Row(
          children: [
            Checkbox(
              value: value,
              onChanged: onChanged,
              activeColor: activeColor,
            ),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class SwitchField extends StatelessWidget {
  final String label; // Label di atas
  final String title; // Teks di samping switch
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;
  final Color? activeTrackColor;

  const SwitchField({
    super.key,
    required this.label,
    required this.title,
    required this.value,
    required this.onChanged,
    this.activeColor = AppColors.primary,
    this.activeTrackColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
        Row(
          children: [
            Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: activeColor,
              activeTrackColor: activeTrackColor ?? activeColor.withValues(alpha: 0.4),
            ),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
