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
  int k = 0;
  plusFunc() {
    setState(() {
      k++;
    });
  }

  minusFunc() {
    setState(() {
      k--;
    });
  }

  @override
  build(c) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              color: Colors.blueAccent,
              child: ElevatedButton(
                child: Text("Прибавить"),
                onPressed: plusFunc,
              ),
            ),
            for (var i = 0; i < k; i++) Text(k.toString()),
            Container(
              color: Colors.blueAccent,
              child: ElevatedButton(
                child: Text("Убавить"),
                onPressed: minusFunc,
              ),
            ),
            for (var i = 0; i < k; i++) Text(k.toString()),
          ],
        ),
      ),
    );
  }
}
