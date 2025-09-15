import 'package:belajar_flutter/number_generator.dart';
import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Stream Builder')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: StreamBuilder(
            stream: NumberGenerator().generate(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text(
                  '${snapshot.error}',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                );
              }
              if (!snapshot.hasData) {
                return CircularProgressIndicator();
              }

              return Text(
                'Number : ${snapshot.data}',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              );
            },
          ),
        ),
      ),
    );
  }
}
