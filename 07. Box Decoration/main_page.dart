import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Box Decoration')),
      body: decoration(),
    );
  }

  Widget decoration() {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.blue,
          // border: Border.all(color: Colors.black, width: 3),
          // borderRadius: BorderRadius.circular(20),
          // borderRadius: BorderRadius.only(
          //   bottomRight: Radius.circular(30),
          //   topRight: Radius.circular(30),
          // ),
          gradient: LinearGradient(
            colors: [Colors.amber, Colors.red],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          image: const DecorationImage(
            image: NetworkImage(
              "https://radiostar.harianjogja.com/assets/2018/01/sheila-on-7.jpg",
            ),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 5,
              spreadRadius: 5,
              offset: Offset(5, 5),
            ),
          ],
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
