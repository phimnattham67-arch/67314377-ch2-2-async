import 'dart:async';

Future<void> main() async {
  StreamController<String> controller = StreamController<String>();

  controller.stream.listen(
    (message) {
      print("Notification: $message");
    },
    onDone: () {
      print("Notification stream closed.");
    },
  );

  controller.add("New message received.");
  controller.add("Your profile has been updated.");
  controller.add("Download completed.");

  await controller.close();
}