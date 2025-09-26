import 'package:based_project/pageroute/animated_route.dart';
import 'package:based_project/widget.dart';
import 'package:flutter/material.dart';

class PageMain extends StatefulWidget {
  const PageMain({super.key});

  @override
  State<PageMain> createState() => _PageMainState();
}

class _PageMainState extends State<PageMain> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page None',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'None',
                  ),
                  type: TransitionType.none,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Scale',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Scale',
                  ),
                  type: TransitionType.scale,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Center Scale',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Center Scale',
                  ),
                  type: TransitionType.centerScale,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Slide',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Slide',
                  ),
                  type: TransitionType.slide,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Fade',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Fade',
                  ),
                  type: TransitionType.fade,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Slide Right To Left',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Slide Right To Left',
                  ),
                  type: TransitionType.slideRightToLeft,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Slide Bottom To Top',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Slide Bottom To Top',
                  ),
                  type: TransitionType.slideBottomToTop,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Fade Slide',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Fade Slide',
                  ),
                  type: TransitionType.fadeSlide,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Rotation',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Rotation',
                  ),
                  type: TransitionType.rotation,
                );
              },
            ),
            const SizedBox(height: 10),
            CustomInkwell(
              txt: 'Page Size',
              onTap: () {
                context.pushPage(
                  const ViewPage(
                    type: 'Size',
                  ),
                  type: TransitionType.size,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ViewPage extends StatelessWidget {
  final String type;
  const ViewPage({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('View Page'),
      ),
      body: Center(
        child: Text('View Page tipe $type'),
      ),
    );
  }
}
