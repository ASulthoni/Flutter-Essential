import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Padding Widget')),
      body: padding(),
    );
  }

  Widget padding() {
    return Container(
      color: Colors.grey,
      child: const Row(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 10, 0),
            child: Text('Home'),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 10, 0),
            child: Text('Profil'),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 10, 0),
            child: Text('Kegiatan'),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 10, 0),
            child: Text('Masukan'),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 10, 0),
            child: Text('Tentang Kami'),
          ),
        ],
      ),
    );
  }
}
