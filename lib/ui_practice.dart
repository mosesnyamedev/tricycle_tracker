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
          title: const Text(
            'UI PRACTICE',
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                height: 130,
                color: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Text(
                      'Search',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),

                    IconButton(
                      icon: const Icon(Icons.search, color: Colors.white),
                      onPressed: () {
                        //we
                      },
                    ),
                  ],
                ),
              ),

              Spacer(),
              Container(
                height: 130,
                color: Colors.green,
                child: const Center(
                  child: Text('BOTTOM', style: TextStyle(color: Colors.white)),
                ),
              ),
              Container(
                height: 80,
                color: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Setting',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),

                    IconButton(
                      icon: const Icon(Icons.settings, color: Colors.white),
                      onPressed: () {
                        //we will add logic here
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
