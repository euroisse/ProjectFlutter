import 'package:flutter/material.dart';

class DiscussionsPage extends StatelessWidget {
  const DiscussionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Discussions'),
      //   backgroundColor: Theme.of(context).colorScheme.primary,
      // ),
      body: ListView(
        padding: EdgeInsets.all(40),
        children: [
          ElevatedButton(
            onPressed: (){},
            child: const Text('Button Avec Elevation'),
            style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),

            ),padding: EdgeInsets.all(8)),
          ),
          OutlinedButton(
            child: const Text("Button avec Contour"),
            onPressed: (){},
          ),
          TextButton(
            onPressed: (){},
            child: const Text("Button avec Text"),
          ),
          IconButton(onPressed: (){}, icon: Icon(Icons.home))
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){}, child: Icon(Icons.add),
      elevation: 0,
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,),
    );
  }
}
