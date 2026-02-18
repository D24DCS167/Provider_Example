import 'dart:async';
import 'package:flutter/material.dart';

class WhyProviderScreen extends StatefulWidget {
  const WhyProviderScreen({super.key});

  @override
 State<WhyProviderScreen> createState() => WhyProviderScreenState();
}

class WhyProviderScreenState extends State<WhyProviderScreen>
{
  int count = 0;
  @override
  void initState(){
    super.initState();
    Timer.periodic(Duration(seconds: 1),(timer){
      count++;
      setState(() {
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    print('Building WhyProviderScreen');
    return Scaffold(
      appBar: AppBar(
        title: Text('Why Provider?'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text(DateTime.now().hour.toString()+":"+DateTime.now().minute.toString()+":"+
                DateTime.now().second.toString(), style: const TextStyle(fontSize: 24)),
          ),
          Center(
            child: Text(count.toString(), style: const TextStyle(fontSize: 24)),
          )
        ],),
    );
  }
}