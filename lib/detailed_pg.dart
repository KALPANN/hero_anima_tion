import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class detailedpg extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text("Detailed pg"),

     ),
     body:
    Center(
      child: Hero(tag: "background",
          child: Image.asset("assets/images/landscape.jpg", height: 280,width: 390),
      ),
    ),
   );
    throw UnimplementedError();
  }


}