import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mengubah Jenis Font')),
      body: ubahFont(),
    );
  }

  Widget ubahFont() {
    return const Center(
      child: Text(
        'Hallo halo bandung ibu kota periangan',
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}
