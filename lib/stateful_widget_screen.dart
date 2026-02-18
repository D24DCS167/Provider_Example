import 'package:flutter/material.dart';

class StateFulWidget extends StatefulWidget {
  const StateFulWidget({Key? key}) : super(key: key);

  @override
  State<StateFulWidget> createState() => _StateFulWidgetState();
}
class _StateFulWidgetState extends State<StateFulWidget> {
  int count = 0 ;
  @override
  Widget build(BuildContext context) {
    print('Building Stateful Widget Screen');
    return Scaffold(
      appBar: AppBar(
        title: Text('Stateful Widget Screen'),
      ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(DateTime.now().toString(), style: const TextStyle(fontSize: 24)),
          Container(
            child: Center(child: Text(count.toString(), style: const TextStyle(fontSize: 24))),
          )
        ],),
        floatingActionButton: FloatingActionButton(
          onPressed: (){
            count++;
            print(count);
            setState(() {
              
            });
          },
          child: Icon(Icons.add),
        ),
    );
  }
}


















// By using provider instead of manually writing InheritedWidget, you get:

// simplified allocation/disposal of resources
// lazy-loading
// a vastly reduced boilerplate over making a new class every time
// devtool friendly – using Provider, the state of your application will be visible in the Flutter devtool