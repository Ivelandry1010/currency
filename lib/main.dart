// currencymaterial page was automatically imported when call
//this is known as package importing
import 'package:currency/currencymaterialpage.dart';
//import "./currencymaterialpage.dart"; another way of importing,relative importing
//this importing is based on the current file
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  //created when a new class of a  stateless widget is created cause it extends stateless widget and we need tooverride its fxn
  @override
  //build context tells the position of a widget in the widgetary
  Widget build(BuildContext context) {
/*
material app, built by google. designs how your
app can look. gives also multiple option and provide navigate. better than simply returning 
a text widget
*/
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      //homme is followed by scafold for better rendering
      //scafold structures and sets header, footer and body
      /* currencymaterial class was called from currencymaterialpage
        toreplace the scafold code */
      home: Currencymaterialpage(),
    );
  } //material, scafold, center, text
}
