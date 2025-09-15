import 'dart:developer';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  TextEditingController textEditingController = TextEditingController(
    // text: 'Masukan Katamu',
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Scroll View Vs List View')),
      body: scrollViewVsListView(),
    );
  }

  Widget scrollViewVsListView() {
    return ListView(children: createContainers());
    // return SingleChildScrollView(child: Column(children: createContainers()));
  }

  // return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     child: Row(children: createContainers()),
  //   );
  // }

  List<Widget> createContainers() => List.generate(
    30,
    (index) => Builder(
      builder: (context) {
        log('Rendering Container $index');
        return UnconstrainedBox(
          child: Container(
            margin: const EdgeInsets.all(20),
            width: 100,
            height: 100,
            color: Colors.red,
            child: Center(
              child: Text(
                index.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
