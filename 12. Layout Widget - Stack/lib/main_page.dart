import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int number = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout Widget-Stack')),
      body: stack(),
    );
  }

  Widget stack() {
    return Container(
      height: 300,
      width: 300,
      color: Colors.blueGrey,
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Container(
            margin: EdgeInsets.all(0),
            height: 100,
            width: 100,
            color: Colors.yellow,
          ),
          Container(
            margin: EdgeInsets.all(20),
            height: 100,
            width: 100,
            color: Colors.green,
          ),
          Container(
            margin: EdgeInsets.all(40),
            height: 100,
            width: 100,
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}
