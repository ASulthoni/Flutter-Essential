import 'dart:developer';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  PageController pageController = PageController(initialPage: 0);
  TextEditingController textEditingController = TextEditingController(
    // text: 'Masukan Katamu',
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: const Text('Page View')),
      body: pageView(),
    );
  }

  // Dengan page view builder
  Widget pageView() {
    return Stack(
      children: [
        PageView.builder(
          controller: pageController,
          onPageChanged: (value) => log('Move to page-index $value'),
          itemCount: 3,
          itemBuilder: (BuildContext context, int index) => Center(
            child: Text(
              'Page ${index + 1}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: 100,
            width: double.infinity,
            color: Colors.teal.shade100,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if ((pageController.page ?? 0) >= 1) {
                        pageController.previousPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    child: const Text('PREV'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      pageController.animateToPage(
                        0,
                        duration: const Duration(microseconds: 500),
                        curve: Curves.easeIn,
                      );
                      // pageController.jumpToPage(0);
                    },
                    child: const Text('HOME'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if ((pageController.page ?? 0) <= 1) {
                        pageController.nextPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    child: const Text('NEXT'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  //  Dengan cara manual
  // Widget pageView() {
  //   return PageView(
  //     onPageChanged: (value) => log('Move to page-index $value'),
  //     children: const [
  //       Center(
  //         child: Text(
  //           'Page 1',
  //           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  //         ),
  //       ),
  //       Center(
  //         child: Text(
  //           'Page 2',
  //           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  //         ),
  //       ),
  //       Center(
  //         child: Text(
  //           'Page 3',
  //           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  //         ),
  //       ),
  //     ],
  //   );
  // }
}
