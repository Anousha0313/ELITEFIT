import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class myapp extends StatefulWidget {
  const myapp({super.key});

  @override
  State<myapp> createState() => _myappState();
}

class _myappState extends State<myapp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
          body: Center(

        child: Text("click"),

      )
      )
    );
  }
}
