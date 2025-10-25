import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hero_anima_tion/detailed_pg.dart';



void main (){
  runApp(FlutterApp());
}
class FlutterApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "FlutterApp",
      debugShowCheckedModeBanner: false  ,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Homepg(),
    );
  }
}


class Homepg extends StatefulWidget {
  @override
  State<Homepg> createState() => _HomepgState();
}

class _HomepgState extends State<Homepg> with SingleTickerProviderStateMixin {
  late final Animation animation ;
  late final AnimationController animationController ;
  late final  Animation colorAnimation;
  @override
  void initState() {

    super.initState();
    animationController = AnimationController(vsync: this, duration: Duration(seconds: 4));
    animation = Tween(begin: 0.0,end:  400.0).animate(animationController);
    colorAnimation  = ColorTween(begin: Colors.greenAccent , end: Colors.redAccent).animate(animationController);
    animationController.addListener((){
      print(animation.value);
      setState(() {

      });
      animationController.repeat(reverse: true);
    }   );
    animationController.forward();
  }
 var arr = [1,2,3,4,5,6,7,8,9,10];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar:  AppBar(
          title: Text("Hero animation,Listwheelscrollview,Tween "),
        ),
        body:
        Center(
          child: Container(
          width: animation.value,
            height: 100,
            color: colorAnimation.value,
          ),
        ),







                                 //Listwheelscrollview
        // Center(
        //   child: ListWheelScrollView(
        //     itemExtent: 150,
        //     children:
        //       arr.map((value) =>
        //     Container(
        //       child: Center(child: Text("$value", style: TextStyle(fontSize: 30),)),
        //       decoration: BoxDecoration(
        //         borderRadius: BorderRadius.all(Radius.circular(20)),
        //         color: Colors.greenAccent,
        //       ),
        //       height: 100,
        //       width: double.infinity,
        //
        //     )
        //       ).toList(),
        //
        //   ),
        // )
        //
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
                                   //Hero Animation 
        // Center(
        //   child: InkWell(
        //     onTap: (){
        //       Navigator.push(context,MaterialPageRoute(builder:(context){
        //   return detailedpg();
        //   },
        //       ),
        //       );
        //     },
        //     child: Hero(tag: "background",
        //         child: Image.asset("assets/images/landscape.jpg", height: 100,width: 200)
        //     ),
        //   ),
        // ),







    );

  }
}



