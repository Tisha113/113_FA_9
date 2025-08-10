import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Column and Row Layout"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildBox("1", Colors.red),
              buildBox("2", Colors.green),
              buildBox("3", Colors.blue),
            ],
          ),
          SizedBox(height: 30),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 40),
            width: double.infinity,
            height: 100,
            alignment: Alignment.center,
            color: Colors.orange,
            child: Text(
              "Large Container",
              style: TextStyle(
                 fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildBox("Left", Colors.purple),
              buildBox("Right", Colors.teal),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildBox(String text, Color color) {
    return Container(
      margin: EdgeInsets.all(5),
      width: 80,
      height: 80,
      alignment: Alignment.center,
      color: color,
      child: Text(
        text,
        style: TextStyle(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
