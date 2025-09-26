import 'package:based_project/pageroute/animated_route.dart';
import 'package:flutter/material.dart';

class LoadingFullScreen {
  static void show(
    BuildContext context, {
    String? text,
    Color? colorText,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false, // supaya tidak bisa tap luar untuk close
      barrierColor: Colors.black54, // warna background semi transparan
      builder: (_) => PopScope(
        canPop: false, // disable tombol back
        child: LoadingPage(
          text: text,
          colorText: colorText,
        ),
      ),
    );
  }

  static void hide(BuildContext context) {
    if (context.canPopPage()) {
      context.popPage(); // ini sudah otomatis animasi reverse route yang tadi
    }
  }
}

class LoadingPage extends StatelessWidget {
  final String? text;
  final Color? colorText;
  const LoadingPage({
    super.key,
    this.text,
    this.colorText,
  });

  @override
  Widget build(BuildContext context) {
    // Kalau text null → gunakan default
    final displayText = text ?? 'Tunggu Sebentar';
    // Kalau colorText null → default putih
    final displayColor = colorText ?? Colors.black54;
    return Scaffold(
      backgroundColor: displayColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo.png',
              width: 100,
              height: 100,
            ),
            const SizedBox(height: 20),
            // Text Dynamic
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                displayText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
