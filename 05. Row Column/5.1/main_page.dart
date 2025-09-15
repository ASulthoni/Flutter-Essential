import 'package:flutter/material.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> letters = <String>['F', 'G', 'H', 'I', 'J'];

    return Scaffold(
      appBar: AppBar(title: const Text('Spacing')),
      body: spacing(letters),
    );
  }

  Widget spacing(letters) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            LetterWidget(Letter: 'A'),
            SizedBox(width: 10),
            LetterWidget(Letter: 'B'),
            SizedBox(width: 10),
            LetterWidget(Letter: 'C'),
            SizedBox(width: 10),
            LetterWidget(Letter: 'D'),
            SizedBox(width: 10),
            LetterWidget(Letter: 'E'),
            SizedBox(width: 10),
          ],
        ),
        Divider(),
        Row(
          children: letters
              .map<Padding>(
                toElement: (String letter) => Padding(
                  padding: EdgeInsets.only(
                    right: letter == letters.last ? 0 : 10,
                  ),
                  child: LetterWidget(letter: letter),
                ),
              )
              .toList(),
        ),
        Divider(),
        Row(
          spacing: 10,
          children: <String>['K', 'L', 'M', 'N', '0']
              .map<LetterWidget>(
                toElement: (String e) => LetterWidget(letter: e),
              )
              .toList(),
        ),
      ],
    );
  }
}
