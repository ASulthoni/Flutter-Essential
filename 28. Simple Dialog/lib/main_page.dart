import 'dart:developer';

import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Simple Dialog')),
      body: Center(
        child: SizedBox(
          width: 250,
          child: ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => SimpleDialog(
                  title: const Text(
                    'MY SIMPLE DIALOG',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  contentPadding: EdgeInsetsGeometry.fromLTRB(24, 12, 24, 16),
                  children: [
                    const Text(
                      'This is a simple dialog,this dialog is used'
                      'to display information to the user. do you like it',
                    ),
                    const SizedBox(height: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SimpleDialogOption(
                          child: const Text('Yes'),
                          onPressed: () {
                            Navigator.pop(context, 'Yes');
                          },
                        ),
                        SimpleDialogOption(
                          child: const Text('No'),
                          onPressed: () {
                            Navigator.pop(context, 'No');
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ).then((value) => log('User selected: $value'));
            },
            child: const Text('Simple Dialog'),
          ),
        ),
      ),
    );
  }
}

// simple dialog memiliki banyak parameter namun banyk juga yang serupa dengan dialog-dialog lainya
