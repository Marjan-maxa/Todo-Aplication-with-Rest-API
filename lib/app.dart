import 'package:flutter/material.dart';
import 'package:todo_aplication/Crud.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'Crud',
      routes: {
        'Crud':(context)=>crud(),
      },
    );
  }
}
