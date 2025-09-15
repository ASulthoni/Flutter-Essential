import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout Widget')),
      body: wrap(),
    );
  }

  Widget wrap() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.blueGrey,
      child: Wrap(
        // alignment: WrapAlignment.center,
        // runAlignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        verticalDirection: VerticalDirection.down,
        // direction: Axis.vertical,
        spacing: 10,
        runSpacing: 10,
        children: List.generate(
          9,
          (index) => Container(
            width: index % 2 == 0 ? 150 : 100,
            height: index % 2 == 0 ? 150 : 100,
            color: index % 2 == 0 ? Colors.red : Colors.blue,
            child: Center(
              child: Text(
                index.toString(),
                style: const TextStyle(fontSize: 50, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
