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
  int currentIndex = 1;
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
            fillOpacity: 0.5,
            edgeHighlight: null,
          ),
        ),
        layout: const BottomBarLayout.adaptive(maxWidth: 440),
        body: IndexedStack(
          index: currentIndex,
          children: page
        ),
        child: BottomBarItems(
          selectedIndex: currentIndex,
          onSelected: (i) => setState(() => currentIndex = i),
          indicator: const BottomBarIndicator.pill(),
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