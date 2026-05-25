import 'package:flutter/material.dart';
import 'view/product_list_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: "MVC Navigation",

      home: ProductListView(),
    );
  }
}