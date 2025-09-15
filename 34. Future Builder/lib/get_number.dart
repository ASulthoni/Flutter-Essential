import 'dart:async';
import 'dart:math';

Future<int> getNumber() async {
  await Future.delayed(Duration(seconds: 3));

  // throw TimeoutException('Failed to get number (Time Out)');

  int number = Random().nextInt(100);

  if (number < 50) {
    throw TimeoutException('Failed to get number (Time Out)');
  } else {
    return number;
  }
}
