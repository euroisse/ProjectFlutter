

import 'package:flutter/material.dart';

void main(){
  runApp( MaterialApp(
    theme: ThemeData(
      colorSchemeSeed: Colors.green,
      scaffoldBackgroundColor: Colors.white
    ),
    home: HomePage()
  ));

}

class HomePage extends StatefulWidget{
  const HomePage({super.key});
  @override
  State<HomePage> createState(){
    return HomePageState();
  }
}

class HomePageState extends State<HomePage>{
int counter = 0;
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: Center(child: Text("WHATSAPP"),),
     bottomNavigationBar: NavigationBar(
         backgroundColor: Colors.white,
         destinations: [
       NavigationDestination(
           icon: Icon(Icons.message),
           label: 'Discussions'),
       NavigationDestination(
           icon: Icon(Icons.filter_tilt_shift),
           label: 'Actus'),
       NavigationDestination(
           icon: Icon(Icons.group),
           label: 'Communautes'),
       NavigationDestination(
           icon: Icon(Icons.phone),
           label: 'Appels')
     ]),
   );
  }
}