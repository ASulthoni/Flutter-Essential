import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Layout Widget')),
      body: align(),
    );
  }

  Widget align() {
    return Align(
      alignment: Alignment(-0.5, -1),
      child: SizedBox(
        width: 300,
        child: Text(
          'Ini adalah percobaan untuk melihat tampilan dari align',
          textAlign: TextAlign.justify,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
