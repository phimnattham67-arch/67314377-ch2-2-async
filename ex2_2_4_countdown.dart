Stream<dynamic> countdown(int from) async* {
  for (int i = from; i >= 0; i--) {
    yield i;
    await Future.delayed(Duration(seconds: 1));
  }

  yield "Time's up!";
}

Future<void> main() async {
  await for (var value in countdown(5)) {
    print(value);
  }
}