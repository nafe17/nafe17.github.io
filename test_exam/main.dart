import 'package:material_ui/material_ui.dart';

void main() {
  print("хэло вёрлд");
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  @override
  createState() {
    return MyAppState();
  }
}

class MyAppState extends State {
  @override
  build(c) {
    return Scaffold(
      body: Container(
        color: Colors.blueAccent,
        child: ElevatedButton(child: Text("hello"), onPressed: null),
      ),
    );
  }
}
