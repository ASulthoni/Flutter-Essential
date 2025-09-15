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
      appBar: AppBar(title: const Text('Stateless & Stateful Widget')),
      body: statefulWidget(),
    );
  }

  Widget statefulWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$number', style: GoogleFonts.poppins(fontSize: 40)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              number++;
              log('$number');
              setState(() {});
            },
            child: const Text('Increment'),
          ),
        ],
      ),
    );
  }
}
