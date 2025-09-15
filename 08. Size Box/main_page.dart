import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Box Decoration')),
      body: sizeBox(),
    );
  }

  Widget sizeBox() {
    return const Center(
      child: Column(
        children: [
          SizedBox(
            width: 200,

            child: Text('Halo halo bandung ibu kota periangan'),
          ),
          SizedBox(height: 20),
          SizedBox(child: Text('Sudah Lama Beta tidak berjumpa dengan kau')),
        ],
      ),
    );
  }
}
