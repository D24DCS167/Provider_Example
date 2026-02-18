//Single provider example with Consumer widget
import 'package:flutter/material.dart';
import 'package:flutter_application_1/provider/count_proider.dart';
import 'package:provider/provider.dart';

class CountExample extends StatefulWidget {
  const CountExample({Key? key}) : super(key: key);

  @override
  _CountExampleState createState() => _CountExampleState();
}

class _CountExampleState extends State<CountExample> {
  @override
  Widget build(BuildContext context) {

    final countProvider = Provider.of<CountProvider>(context,listen: false);
    print("build");
    return Scaffold(
      appBar: AppBar(
        title: Text('Count Example for Provider'),
      ),
      body : Center(
        child: Consumer<CountProvider>(builder: (context , value , child)
        {
          print('Consumer Rebuild');
          return Text(value.count.toString(), style: TextStyle(fontSize: 40),);
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          countProvider.setCount();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}