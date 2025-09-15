import 'dart:developer';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Gesture Detector')),
      body: gestureDetector(),
    );
  }

  // Dengan page view builder
  Widget gestureDetector() {
    return Center(
      child: GestureDetector(
        // onTap: () => log('Tap!'),
        // onTapDown: (details) => log(
        //   'Tap Down! ${details.globalPosition} ${details.localPosition} ${details.kind}',
        // ),
        // onTapUp: (details) => log(
        //   'Tap Up! ${details.globalPosition} ${details.localPosition} ${details.kind}',
        // ),
        // onTapCancel: () => log('Tap Cancel'),
        // onDoubleTap: () => log('Double Tap!'),
        // onDoubleTapDown: (details) => log(
        //   'Double Tap Down! ${details.globalPosition} ${details.localPosition} ${details.kind}',
        // ),
        // onDoubleTapCancel: () => log('Double Tap Cancel!'),
        onLongPress: () => log('Long Press!'),
        onLongPressDown: (details) => log(
          'Long Press Down! ${details.globalPosition} ${details.localPosition} ${details.kind}',
        ),
        onLongPressStart: (details) => log(
          'Long Press Start! ${details.globalPosition} ${details.localPosition} ',
        ),
        onLongPressUp: () => log('Long Press Up!'),
        onLongPressEnd: (details) => log(
          'Long Press Down! ${details.globalPosition} ${details.localPosition}',
        ),
        onLongPressMoveUpdate: (details) => log(
          'Long Press Move Update! ${details.globalPosition} ${details.localPosition} ${details.localOffsetFromOrigin} ${details.offsetFromOrigin}',
        ),
        onLongPressCancel: () => log('On Long Press Cancel!'),
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.red, Colors.blue],
            ),
          ),
        ),
      ),
    );
  }
}
