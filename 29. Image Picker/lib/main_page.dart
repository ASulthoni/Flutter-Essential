import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  XFile? image;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Image Picker')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Container(
              width: double.infinity,
              height: 100,
              decoration: BoxDecoration(
                color: image == null ? Colors.grey.shade200 : null,
                image: image != null
                    ? DecorationImage(image: FileImage(File(image!.path)))
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                ImagePicker()
                    .pickImage(
                      source: ImageSource.camera,
                      preferredCameraDevice: CameraDevice.front,
                    )
                    .then((value) {
                      setState(() {
                        image = value;
                      });
                    });
              },
              child: const Text('Ambil dari Camera'),
            ),
            ElevatedButton(
              onPressed: () async {
                ImagePicker().pickImage(source: ImageSource.gallery).then((
                  value,
                ) {
                  setState(() {
                    image = value;
                  });
                });
              },
              child: const Text('Ambil Foto dari galeri'),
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