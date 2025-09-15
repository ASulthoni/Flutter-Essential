class NumberGenerator {
  Stream<int> generate() async* {
    int number = 0;

    while (true) {
      await Future.delayed(Duration(seconds: 1));

      if (number > 0 && number % 5 == 0) {
        yield* Stream.error('Generated number is divisible by 5');
      } else {
        yield number;
      }
      number += 1;
    }
  }
}
