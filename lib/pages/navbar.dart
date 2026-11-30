import 'package:flutter/material.dart';
import 'package:flutter_floating_bottom_bar/flutter_floating_bottom_bar.dart';
import 'package:the_catholic_faith/pages/home.dart';
import 'package:the_catholic_faith/pages/prayers.dart';
import 'package:the_catholic_faith/pages/menu.dart';

class Bar extends StatefulWidget {
  const Bar({super.key});

  @override
  State<Bar> createState() => _BarState();
}

class _BarState extends State<Bar> {
  var theme = 'Light';
  int currentIndex = 0;
  List<Widget> page = const [
    Home(),
    Prayers(),
    Menu(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BottomBar(
        theme: BottomBarThemeData(
          surface: BottomBarSurface.glass(
            blur: 24,
            fillOpacity: 0.7,
            edgeHighlight: const Color.fromARGB(162, 255, 255, 255),
            shadows: <BoxShadow>[
              BoxShadow(
                color: const Color.fromARGB(73, 0, 0, 0),
                offset: const Offset(0, 5),
                blurRadius: 5.0,           // Softness of the shadow
                spreadRadius: 1.0,          // Size expansion before blur
                blurStyle: BlurStyle.normal,
              )
            ]
          ),
        ),
        layout: const BottomBarLayout.adaptive(
          maxWidth: 440,
          borderRadius: BorderRadius.all(Radius.circular(10000))
        ),
        body: IndexedStack(
          index: currentIndex,
          children: page
        ),
        child: BottomBarItems(
          dragToSelect: true,
          selectedIndex: currentIndex,
          onSelected: (i) => setState(() => currentIndex = i),
          indicator: const BottomBarIndicator.pill(borderRadius: BorderRadius.all(Radius.circular(10000))),
          indicatorMotion: CupertinoMotion.snappy(extraBounce: 0.01),
          children: [
            BottomBarItem(icon: const Icon(Icons.home), label: const Text('Home')),
            BottomBarItem(icon: const Icon(Icons.book), label: const Text('Prayers')),
            BottomBarItem(icon: const Icon(Icons.menu), label: const Text('Menu')),
          ],
        ),
      )
    );
  }
}