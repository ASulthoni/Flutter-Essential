import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Container')),
      body: chalenge2(),
    );
  }

  Widget baris1() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.topCenter,
          width: 100,
          height: 100,
          margin: EdgeInsets.fromLTRB(20, 10, 10, 5),
          color: Colors.purple,
          child: Icon(Icons.home, size: 40, color: Colors.blue),
        ),
        Container(
          width: 100,
          height: 100,
          margin: EdgeInsets.fromLTRB(5, 10, 10, 5),
          color: Colors.yellow,
        ),
        Container(
          width: 100,
          height: 100,
          margin: EdgeInsets.fromLTRB(5, 10, 10, 5),
          color: Colors.green,
        ),
        Container(
          width: 100,
          height: 100,
          margin: EdgeInsets.fromLTRB(5, 10, 5, 5),
          color: Colors.pink,
        ),
      ],
    );
  }

  Widget baris2() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(width: 100, height: 100, color: Colors.orange),
        Container(width: 100, height: 100, color: Colors.black),
        Container(width: 100, height: 100, color: Colors.blue),
        Container(width: 100, height: 100, color: Colors.blueGrey),
      ],
    );
  }

  Widget chalenge1() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              // margin: EdgeInsets.fromLTRB(10, 10, 0, 0),
              color: Colors.red,
              child: Icon(Icons.home, size: 40, color: Colors.yellow),
            ),
            Container(
              width: 50,
              height: 50,
              // margin: EdgeInsets.fromLTRB(0, 10, 10, 0),
              color: Colors.green,
              child: Icon(Icons.holiday_village, size: 40, color: Colors.blue),
            ),
          ],
        ),

        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 50,
              height: 50,
              // margin: EdgeInsets.fromLTRB(0, 10, 10, 10),
              color: Colors.blue,
            ),
            Container(
              width: 50,
              height: 50,
              color: Colors.orange,
              child: Icon(Icons.abc, size: 40, color: Colors.blue),
            ),
          ],
        ),
      ],
    );
  }

  Widget chalenge2() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            Container(
              width: 70,
              height: 70,
              color: Colors.orange,
              child: Icon(Icons.access_alarm, size: 40, color: Colors.blue),
            ),
          ],
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(width: 70, height: 70, color: Colors.orange),
            Container(width: 70, height: 70, color: Colors.black),
            Container(width: 70, height: 70, color: Colors.blue),
          ],
        ),
        Column(
          children: [
            Container(width: 70, height: 70, color: Colors.green),
            Container(width: 70, height: 70, color: Colors.orange),
            Container(width: 70, height: 70, color: Colors.purple),
          ],
        ),
      ],
    );
  }
}
