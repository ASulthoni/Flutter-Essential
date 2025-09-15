import 'dart:developer';

import 'second_page.dart';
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
      appBar: AppBar(title: const Text('About Dialog')),
      body: Center(
        child: SizedBox(
          width: 250,
          child: ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AboutDialog(
                  applicationName: 'About Dialog',
                  applicationVersion: '1.00',
                  applicationIcon: Icon(Icons.info),
                  applicationLegalese: '2025 About Dialog',
                  children: [Text('This is a simple About dialog example')],
                ),
              );
            },
            child: const Text('About'),
          ),
        ),
      ),
    );
  }
}

  //  navigator ada beberapa methode
  //  1. Push adalah methode untuk menaruh sebuah page baru di atas page yang ada sekarang
  //  2. Push replacement adalah methode yang mengganti page yang saat ini ada dengan page
  //  yang baru (page saat ini di buang di tambahkan page baru)
  //  3. Pop adalah menghilangkan atau membuang page yang ada saat ini jadi pindah lagi ke page sebelumnya
  //  4. Pop Until adalah memindahkan atau membuang page saat ini lalu page sebelumnya
  //  dan seterusnya sampai memenuhi syarat tertentu

  // Dengan page view builder
