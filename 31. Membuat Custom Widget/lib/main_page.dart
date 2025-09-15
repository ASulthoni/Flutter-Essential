import 'package:belajar_flutter/on_off_indicator.dart';
import 'package:belajar_flutter/state_viewer.dart';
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
      appBar: AppBar(title: const Text('Custom Widget')),
      body: Center(child: StateViewer()),
    );
  }
}
