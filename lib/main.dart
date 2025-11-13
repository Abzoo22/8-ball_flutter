import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  return runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        appBar: AppBar(
          title: Text('magic 8 ball'),
          backgroundColor: const Color.fromARGB(255, 244, 244, 243),
        ),
        body: magicball(),
      ),
    ),
  );
}

class magicball extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<magicball> {
  int imgenum = 1;
  @override
  void setnum() {
    setState(() {
      imgenum = Random().nextInt(5) + 1;
    });
  }
 
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                setnum();
              },
              child: Image.asset('images/ball$imgenum.png'),
            ),
          ),
        ],
      ),
    );
  }
}
