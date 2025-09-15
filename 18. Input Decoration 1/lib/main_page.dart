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
      appBar: AppBar(title: const Text('Input Decoration')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: textEditingController,
              // obscureText: true
              // obscuringCharacter: '*',
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
              cursorColor: Colors.red,
              inputFormatters: [
                TextInputFormatter.withFunction(
                  (oldValue, newValue) =>
                      TextEditingValue(text: newValue.text.toUpperCase()),
                ),
              ],
              onChanged: (value) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Isi datamu disini',
                hintStyle: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.normal,
                ),
                // hintMaxLines: 2,
                // labelText: 'Input Text',
                labelStyle: TextStyle(
                  color: Colors.red.shade900,
                  fontWeight: FontWeight.bold,
                ),
                floatingLabelAlignment: FloatingLabelAlignment.start,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                label: Container(
                  padding: const EdgeInsets.all(3),
                  color: Colors.red.shade900,
                  child: Text(
                    'Input Datamu',
                    style: TextStyle(
                      color: Colors.red.shade100,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                helperText: 'This is an helper text',
                helperStyle: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
                // helperMaxLines: 2,
                counterText: '${textEditingController.text.length}',
                counterStyle: TextStyle(color: Colors.red.shade900),
                counter: Container(
                  padding: const EdgeInsets.all(3),
                  color: Colors.red.shade900,
                  child: Text(
                    '${textEditingController.text.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // errorText: 'This is an error text',
                errorStyle: TextStyle(
                  color: Colors.pink,
                  fontWeight: FontWeight.bold,
                ),
                errorMaxLines: 2,
                error: Container(
                  padding: const EdgeInsets.all(3),
                  color: Colors.grey.shade300,
                  child: const Text(
                    'This is An Eror Message',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              textEditingController.text,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
