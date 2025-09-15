import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Text Widget')),
      body: sizeBox(),
    );
  }

  Widget sizeBox() {
    return const Center(
      child: SizedBox(
        width: 200,
        child: Text(
          'Halo halo bandung ibu kota periangan lalalalalalalala',
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            backgroundColor: Colors.cyan,
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            shadows: [
              Shadow(blurRadius: 0, color: Colors.black, offset: Offset(1, 1)),
            ],
            letterSpacing: 0,
            wordSpacing: 0,
            decoration: TextDecoration.lineThrough,
            // decorationThickness: Colors.black,
            decorationStyle: TextDecorationStyle.wavy,
          ),
        ),
      ),
    );
  }
}
