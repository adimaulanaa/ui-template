import 'package:based_project/loading/loading_full_screen.dart';
import 'package:based_project/loading/loading_full_screen_icons.dart';
import 'package:based_project/loading/popup.dart';
import 'package:based_project/widget.dart';
import 'package:flutter/material.dart';

class LoadingMain extends StatefulWidget {
  const LoadingMain({super.key});

  @override
  State<LoadingMain> createState() => _LoadingMainState();
}

class _LoadingMainState extends State<LoadingMain> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Loading'),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Loading Full Screen Sukses',
              onTap: () async {
                LoadingFullScreen.show(context);
                await Future.delayed(const Duration(seconds: 2));
                // ignore: use_build_context_synchronously
                LoadingFullScreen.hide(context);

                // Setelah loading, tampilkan popup sukses
                ResultPopup.showSuccess(
                  // ignore: use_build_context_synchronously
                  context,
                  title: 'Succcess',
                  message: 'Data berhasil disimpan',
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Loading Full Screen Gagal',
              onTap: () async {
                LoadingFullScreen.show(context);
                await Future.delayed(const Duration(seconds: 2));
                // ignore: use_build_context_synchronously
                LoadingFullScreen.hide(context);

                ResultPopup.showError(
                  // ignore: use_build_context_synchronously
                  context,
                  title: 'Something went wrong',
                  message: 'Data gagal disimpan',
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Loading Full Screen Info',
              onTap: () async {
                LoadingFullScreen.show(context);
                await Future.delayed(const Duration(seconds: 1));
                // ignore: use_build_context_synchronously
                LoadingFullScreen.hide(context);

                ResultPopup.showInfo(
                  // ignore: use_build_context_synchronously
                  context,
                  title: 'Information Alert',
                  message: 'Informasi penting aplikasi',
                );
              },
            ),
            const SizedBox(height: 20),
            const Text("--------------------------"),
            const SizedBox(height: 20),
            CustomInkwell(
              txt: 'Loading Icons',
              onTap: () async {
                LoadingFullScreenIcons.show(context);
                await Future.delayed(const Duration(seconds: 10));
                // ignore: use_build_context_synchronously
                LoadingFullScreenIcons.hide(context);

                // ResultPopup.showInfo(
                //   // ignore: use_build_context_synchronously
                //   context,
                //   title: 'Information Alert',
                //   message: 'Informasi penting aplikasi',
                // );
              },
            ),
          ],
        ),
      ),
    );
  }
}
