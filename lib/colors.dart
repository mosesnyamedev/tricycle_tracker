import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('UI Practice'),
          centerTitle: true,
          backgroundColor: Colors.grey,
        ),
        body: Column(
          children: [
            Container(
              height: 130,
              color: Colors.red,
              child: const Center(
                child: Text('RED', style: TextStyle(color: Colors.white)),
              ),
            ),
            Container(
              height: 130,
              color: Colors.purple,
              child: const Center(
                child: Text('PURPLE', style: TextStyle(color: Colors.white)),
              ),
            ),
            Container(
              height: 130,
              color: Colors.blue,
              child: const Center(
                child: Text('BLUE', style: TextStyle(color: Colors.white)),
              ),
            ),
            Container(
              height: 130,
              color: Colors.green,
              child: const Center(
                child: Text('GREEN', style: TextStyle(color: Colors.white)),
              ),
            ), //Expanded(child:Container(color:Colors.blue,child:const Center(child:Text('MIDDLE(Expands)',style:TextStyle(color:Colors.white))))),
            Container(
              height: 130,
              color: Colors.yellow,
              child: const Center(
                child: Text('YELLOW', style: TextStyle(color: Colors.white)),
              ),
            ),
            Container(
              height: 130,
              color: Colors.orange,
              child: const Center(
                child: Text('ORANGE', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
