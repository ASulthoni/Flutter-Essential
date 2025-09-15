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
                labelText: 'Input Text',
                labelStyle: TextStyle(
                  color: Colors.red.shade900,
                  fontWeight: FontWeight.bold,
                ),
                floatingLabelAlignment: FloatingLabelAlignment.center,
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                // label: Container(
                //   padding: const EdgeInsets.all(3),
                //   color: Colors.red.shade900,
                //   child: Text(
                //     'Input Datamu',
                //     style: TextStyle(
                //       color: Colors.red.shade100,
                //       fontWeight: FontWeight.bold,
                //     ),
                //   ),
                // ),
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
                // errorStyle: TextStyle(
                //   color: Colors.pink,
                //   fontWeight: FontWeight.bold,
                // ),
                // errorMaxLines: 2,
                error: Container(
                  padding: const EdgeInsets.all(3),
                  color: Colors.grey.shade300,
                  child: const Text(
                    'This is An Eror Message',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                // icon pada text field
                // Langkah icon 1
                // icon: Icon(Icons.person, color: Colors.blue.shade900),
                // Langkah icon 1
                // icon: Icon(Icons.person),
                // iconColor: Colors.blue.shade900,
                // Langkah icon dengan container
                // icon: Container(
                //   width: 20,
                //   height: 20,
                //   color: Colors.blue.shade900,
                // ),
                // prefix icon adalah icon yang berada di depan text field
                prefixIcon: const Icon(Icons.person),
                prefixIconColor: Colors.blue.shade900,
                // prefix text adalah text yang berada di depan text field di belakang icon
                prefixText: 'Name',
                // prefix typenya nullable widget jadi bisa di custom menggunakan container
                // prefix: Container(
                //   padding: const EdgeInsets.all(5),
                //   color: Colors.red.shade900,
                //   child: const Text(
                //     'Name',
                //     style: TextStyle(color: Colors.white),
                //   ),
                // ),
                // suffix icon adalah icon yang berada di belakang text field
                suffixIcon: const Icon(Icons.coffee),
                suffixIconColor: Colors.blue.shade900,
                suffixText: 'SUFFIX',
                suffixStyle: TextStyle(
                  color: Colors.blue.shade900,
                  fontWeight: FontWeight.bold,
                ),

                // Kita juga bisa custom suffix dengan container
                // suffix: Container(
                //   padding: const EdgeInsets.all(5),
                //   // color: Colors.red.shade900,
                //   child: const Text(
                //     'SUFFIX',
                //     style: TextStyle(color: Colors.blue),
                //   ),
                // ),
                fillColor: Colors.grey.shade100,
                filled: true,
                // enabledBorder: InputBorder.none,
                // enabledBorder: UnderlineInputBorder(
                //   borderSide: BorderSide(
                //     color: Colors.yellow.shade600,
                //     width: 2,
                //   ),
                //   borderRadius: BorderRadius.circular(10),
                // ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.yellow.shade600,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.blueGrey.shade600,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  gapPadding: 10,
                  borderSide: BorderSide(
                    color: Colors.green.shade900,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.pink.shade100, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  gapPadding: 10,
                  borderSide: BorderSide(color: Colors.pink.shade600, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              // enabled: false,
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
