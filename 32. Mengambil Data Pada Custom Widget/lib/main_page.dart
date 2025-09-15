import 'package:belajar_flutter/state_viewer.dart';
import 'package:belajar_flutter/states.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  States _states = States.safe;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Mengambil Data Custom Widget')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_states.toString()),
            const SizedBox(height: 20),
            StateViewer(
              initialState: _states,
              onStateChanged: (state) => setState(() {
                _states = state;
              }),
            ),
          ],
        ),
      ),
    );
  }
}
