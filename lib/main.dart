import 'package:flutter/material.dart';
import 'package:todoapp/pages/actus.dart';
import 'package:todoapp/pages/appels.dart';
import 'package:todoapp/pages/communaute.dart';
import 'package:todoapp/pages/discussions.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  final pages = [
    DiscussionsPage(),
    ActusPage(),
    CommunautePage(),
    AppelsPage(),
  ];

  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[pageIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.grey, width: 0.2),
          ),
        ),
        child: NavigationBar(
          selectedIndex: pageIndex,
          onDestinationSelected: (int index) {
            setState(() {
              pageIndex = index;
            });
          },
          backgroundColor: Colors.white,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.message),
              label: 'Discussions',
            ),
            NavigationDestination(
              icon: Icon(Icons.filter_tilt_shift),
              label: 'Actus',
            ),
            NavigationDestination(
              icon: Icon(Icons.group),
              label: 'Communautés',
            ),
            NavigationDestination(
              icon: Icon(Icons.phone),
              label: 'Appels',
            ),
          ],
        ),
      ),
    );
  }
}
