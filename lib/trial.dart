import 'package:flutter/material.dart';

void main() {
  runApp(
    const MyApp(),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override Widget build(BuildContext context){return MaterialApp(title:'MosAp Base',
  theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:Colors.green),),
  home:const Scaffold(body:Center(child:Text('MosAp Base is Alive',style:TextStyle(fontSize:28,color:Colors.blue),),),),);}}
