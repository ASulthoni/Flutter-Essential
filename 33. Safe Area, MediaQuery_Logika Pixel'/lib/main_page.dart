import 'dart:developer';

import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    log('${MediaQuery.paddingOf(context)}');
    log('${MediaQuery.sizeOf(context).width}');
    log('${MediaQuery.sizeOf(context).height}');
    log('${MediaQuery.devicePixelRatioOf(context)}');

    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Safe Area, MediaQuery_Logika Pixel')),
      // body: SafeArea(
      body: Padding(
        padding: MediaQuery.paddingOf(context),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(width: 100, height: 100, color: Colors.red),
                Container(width: 100, height: 100, color: Colors.red),
                Container(width: 100, height: 100, color: Colors.red),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(width: 100, height: 100, color: Colors.red),
                Container(width: 100, height: 100, color: Colors.red),
                Container(width: 100, height: 100, color: Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
