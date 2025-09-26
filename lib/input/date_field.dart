import 'package:based_project/utils/media_colors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // untuk format tanggal

class SelectDateField extends StatelessWidget {
  final String label;
  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final Color borderColor;
  final String hintText;

  const SelectDateField({
    super.key,
    required this.label,
    required this.selectedDate,
    required this.onDateSelected,
    this.borderColor = AppColors.primary,
    this.hintText = 'Pilih Tanggal',
  });

  @override
  Widget build(BuildContext context) {
    // Warna border
    final Color enabledColor =
        selectedDate == null ? Colors.grey : borderColor.withValues(alpha: 0.5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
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

        // Field tampilan tanggal
        InkWell(
          onTap: () async {
            DateTime now = DateTime.now();
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: selectedDate ?? now,
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
            );
            if (picked != null) {
              onDateSelected(picked);
            }
          },
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: enabledColor),
              color: Colors.white,
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    selectedDate == null
                        ? hintText
                        : DateFormat('dd MMM yyyy').format(selectedDate!),
                    style: TextStyle(
                      color:
                          selectedDate == null ? Colors.grey : Colors.black87,
                      fontSize: 14,
                      fontStyle: selectedDate == null
                          ? FontStyle.italic
                          : FontStyle.normal,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SelectTimeField extends StatelessWidget {
  final String label;
  final TimeOfDay? selectedTime;
  final ValueChanged<TimeOfDay> onTimeSelected;
  final Color borderColor;
  final String hintText;

  const SelectTimeField({
    super.key,
    required this.label,
    required this.selectedTime,
    required this.onTimeSelected,
    this.borderColor = AppColors.primary,
    this.hintText = 'Pilih Waktu',
  });

  @override
  Widget build(BuildContext context) {
    final Color enabledColor =
        selectedTime == null ? Colors.grey : borderColor.withValues(alpha: 0.5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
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

        // Field tampilan waktu
        InkWell(
          onTap: () async {
            final TimeOfDay now = TimeOfDay.now();
            final TimeOfDay? picked = await showTimePicker(
              context: context,
              initialTime: selectedTime ?? now,
            );
            if (picked != null) {
              onTimeSelected(picked);
            }
          },
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: enabledColor),
              color: Colors.white,
            ),
            child: Row(
              children: [
                const Icon(Icons.access_time, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    selectedTime == null
                        ? hintText
                        : _formatTime(selectedTime!),
                    style: TextStyle(
                      color:
                          selectedTime == null ? Colors.grey : Colors.black87,
                      fontSize: 14,
                      fontStyle: selectedTime == null
                          ? FontStyle.italic
                          : FontStyle.normal,
                    ),
                  ),
                ),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatTime(TimeOfDay time) {
    // convert TimeOfDay ke DateTime untuk formatting pakai intl
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('HH:mm')
        .format(dt); // format 24 jam, ubah sesuai keperluan
  }
}
