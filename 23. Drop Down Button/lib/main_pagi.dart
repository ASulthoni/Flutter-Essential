import 'package:flutter/services.dart';

import 'package:flutter/material.dart';

class MainPagi extends StatefulWidget {
  const MainPagi({super.key});

  @override
  State<MainPagi> createState() => _MainPageState();
}

class _MainPageState extends State<MainPagi> {
  TextEditingController textEditingController = TextEditingController(
    // text: 'Masukan Katamu',
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Input Decoration')),
      body: Padding(padding: EdgeInsets.all(20)),
    );
  }
}
