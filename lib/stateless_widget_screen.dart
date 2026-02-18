import 'package:flutter/material.dart';

// ignore: must_be_immutable
class StateLessWidget extends StatelessWidget {
  StateLessWidget({super.key});

  int x=0;
  @override
  Widget build(BuildContext context) {
    print('Building StateLessWidget');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            child: Center(child: Text(x.toString(), style: const TextStyle(fontSize: 24))),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          x++;
          print(x);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
