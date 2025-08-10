import 'package:flutter/material.dart';
// import 'package:mbshop/splashempty.dart';
import 'package:mbshop/splashscreen.dart';

void main() {
  runApp(const mainscreen());
}
class mainscreen extends StatefulWidget {
  const mainscreen({super.key});

  @override
  State<mainscreen> createState() => _mainscreenState();
}

class _mainscreenState extends State<mainscreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // static ui app for e commerce  in latter you have to change 
      //it according to mvvm and add firebase real  time database and
      home: MubiqueApp(),
    );
  }
}