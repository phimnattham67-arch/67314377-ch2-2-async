void main() {
  print("1. Start");

  Future.delayed(Duration(seconds: 3)).then((_) {
    print("2. Loading complete");
  });

  print("3. End");
}