import 'dart:async';

import 'package:belajar_flutter/get_number.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Future Builder')),
      body: Center(
        child: FutureBuilder(
          future: getNumber(),
          builder: (context, asyncSnapshot) {
            return Text(
              // cara pertama menggunakan hash data
              // '${asyncSnapshot.hasData ? asyncSnapshot.data : 'loading...'}',
              // cara ke dua menggunakan connection state
              '${asyncSnapshot.hasError
                  ? (asyncSnapshot.error! as TimeoutException).message
                  : asyncSnapshot.connectionState == ConnectionState.done
                  ? asyncSnapshot.data
                  : 'loading...'}',
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            );
          },
        ),
      ),
    );
  }
}
