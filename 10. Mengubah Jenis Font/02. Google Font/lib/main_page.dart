import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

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
    return Center(
      child: Text(
        'Hallo halo bandung ibu kota periangan',
        style: GoogleFonts.poppins(),
      ),
    );
  }
}
