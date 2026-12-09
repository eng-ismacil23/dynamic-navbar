import 'package:dynamic_pages/controller/nav_bar_controller.dart';
import 'package:dynamic_pages/view/main_shel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_)=>NavBarController()),
    ],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Main_shell(),
    );
  }
}