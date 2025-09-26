import 'package:based_project/pageroute/animated_route.dart';
import 'package:flutter/material.dart';

class LoadingFullScreenIcons {
  static void show(
    BuildContext context, {
    String? text,
    Color? colorText,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true, // supaya tidak bisa tap luar untuk close
      barrierColor: Colors.black54, // warna background semi transparan
      builder: (_) => PopScope(
        canPop: true, // disable tombol back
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

class LoadingPage extends StatefulWidget {
  final String? text;
  final Color? colorText;

  const LoadingPage({
    super.key,
    this.text,
    this.colorText,
  });

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();

    // Controller animasi: durasi total per detik
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Tween offset: mulai dari kiri (-1.0) ke kanan (1.0)
    _animation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0), // dari kiri layar
      end: const Offset(1.0, 0.0), // ke kanan layar
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    // Jalankan animasi berulang
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayText = widget.text ?? 'Loading...';
    final displayColor = widget.colorText ?? Colors.black54;

    return Scaffold(
      backgroundColor: Colors.white,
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
            SizedBox(height: MediaQuery.of(context).size.height * 0.1),
            // SlideTransition untuk animasi gambar bergerak kiri ke kanan
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 100,
              child: SlideTransition(
                position: _animation,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Image.asset(
                    'assets/logo.png',
                    width: 30,
                    height: 30,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                displayText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: displayColor,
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
