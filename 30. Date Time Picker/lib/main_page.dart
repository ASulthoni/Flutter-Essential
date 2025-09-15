import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  DateTime? selectedDateTime;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Date Time Picker')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              selectedDateTime != null
                  ? selectedDateTime.toString()
                  : 'This is select date and time',
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                print('select date');
                showDialog<DateTime>(
                  context: context,
                  builder: (context) => DatePickerDialog(
                    firstDate: DateTime.now().subtract(Duration(days: 30)),
                    lastDate: DateTime.now(),
                  ),
                ).then((value) {
                  setState(() {
                    {
                      if (value != null) {
                        if (selectedDateTime == null) {
                          selectedDateTime = value;
                        } else {
                          selectedDateTime = selectedDateTime!.copyWith(
                            day: value.day,
                            month: value.month,
                            year: value.year,
                          );
                        }
                      }
                    }
                  });
                });
              },
              child: Text('Pick a date'),
            ),
            ElevatedButton(
              onPressed: () {
                print('select time');
                showDialog(
                  context: context,
                  builder: (context) =>
                      TimePickerDialog(initialTime: TimeOfDay.now()),
                ).then((value) {
                  if (value != null) {
                    setState(() {
                      if (selectedDateTime != null) {
                        selectedDateTime = selectedDateTime!.copyWith(
                          hour: value.hour,
                          minute: value.minute,
                        );
                      } else {
                        selectedDateTime = DateTime.now().copyWith(
                          hour: value.hour,
                          minute: value.minute,
                        );
                      }
                    });
                  }
                });
              },
              child: Text('Pick a time'),
            ),
          ],
        ),
      ),
    );
  }
}


// Untuk permition di android menggunakan permition di AndroidManifest.xml dengan kode ini
// <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
// <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />