import 'dart:async';

Future<String> fetchUserData() async {
  await Future.delayed(Duration(seconds: 2));
  return "User Data fetched";
}

Future<String> fetchUserName() async {
  await Future.delayed(Duration(seconds: 2));
  return "Ali";
}

Future<int> fetchUserAge() async {
  await Future.delayed(Duration(seconds: 2));
  return 12;
}

Stream<int> counterStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 2));
    yield i;
  }
}

Future<void> main() async {
  print("=== Future Task 1.4 ====");
  try {
    print(await fetchUserData());
  } catch (e) {
    print(e);
  }
  // Run Functions Parallely
  var results = await Future.wait([fetchUserName(), fetchUserAge()]);
  print("Name: ${results[0]}, Age:${results[1]}");
  // Listening to Streams
  await for (var value in counterStream()) {
    print("Counter:$value");
  }
  // Transform the Streams
  await for (var value in counterStream().map((v) => v * 10)) {
    print("Transformed Values: $value");
  }
  // Stream Controller Part
  StreamController<int> controller = StreamController();
  // Listen to Controller Stream
  controller.stream.listen(
    (data) => print("Data: $data"),
    onError: (e) => print("Error:$e"),
    onDone: () => print("Stream Finished"),
  );
  controller.add(1);
  controller.add(2);
  controller.addError("Manual Error");
  await controller.close();
}
