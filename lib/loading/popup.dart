import 'package:based_project/pageroute/animated_route.dart';
import 'package:based_project/utils/botton.dart';
import 'package:flutter/material.dart';

class ResultPopup {
  /// Popup Sukses
  static Future<void> showSuccess(
    BuildContext context, {
    String? title,
    String? message,
  }) {
    return _showDialog(
      context,
      icon: Icons.check_circle_rounded,
      iconColor: Colors.green,
      title: title ?? 'Berhasil',
      message: message ?? 'Aksi telah berhasil dilakukan',
    );
  }

  /// Popup Gagal
  static Future<void> showError(
    BuildContext context, {
    String? title,
    String? message,
  }) {
    return _showDialog(
      context,
      icon: Icons.error_rounded,
      iconColor: Colors.red,
      title: title ?? 'Gagal',
      message: message ?? 'Terjadi kesalahan',
    );
  }

  /// Popup Info
  static Future<void> showInfo(
    BuildContext context, {
    String? title,
    String? message,
  }) {
    return _showDialog(
      context,
      icon: Icons.info_rounded,
      iconColor: Colors.yellow,
      title: title ?? 'Informasi',
      message: message ?? 'Info penting aplikasi',
    );
  }

  static Future<void> _showDialog(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String message,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.only(top: 15, right: 20, left: 20, bottom: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Animasi Icon
                Icon(icon, color: iconColor, size: 64),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 15),
                UIButton(
                  label: 'OK', // teks di tombol
                  type: UIButtonType.filled,
                  size: UIButtonSize.medium, // ukuran tombol
                  onPressed: () {
                    context.popPage();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
