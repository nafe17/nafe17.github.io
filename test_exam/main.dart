import 'package:flutter/material.dart';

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

class MyAppState extends State<MyApp> {
  String _counter = 'lll';
  TextEditingController myController = TextEditingController();
  void _incrementCounter() {
    setState(() {
      _counter = myController.text;
    });
  }

  @override
  build(c) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(controller: myController),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: Text('Add'),
                ),
                ElevatedButton(onPressed: () {}, child: Text('Edit')),
                ElevatedButton(onPressed: () {}, child: Text('Delete')),
              ],
            ),
            Row(children: [for (var i = 0; i < 10; i++) Text(_counter)]),
          ],
        ),
      ),
    );
  }
}
