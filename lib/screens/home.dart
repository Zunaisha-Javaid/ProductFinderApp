import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:product_finding_app/main.dart';
import 'package:product_finding_app/provider/favorite_provider.dart';
import 'package:provider/provider.dart';


class MyApp extends StatelessWidget{
  const MyApp({Key? key}) :super (key:key);
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (context) => FavoriteProvider(),
      child: const MaterialApp(
          home: MyHomePage(title: 'Products',)
      ),);
  }
  
}