import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/provider/example_one_provider.dart';

class ExampleOneScreen extends StatefulWidget {
  const ExampleOneScreen({super.key});

  @override
  _ExampleOneScreenState createState() => _ExampleOneScreenState();
}

class _ExampleOneScreenState extends State<ExampleOneScreen> {

  @override
  Widget build(BuildContext context) {
    print('build');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Multi Provider'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer<ExampleOneProvider>(builder : (context ,value,child){
            return Slider(
            min: 0,
            max: 1,
            value: value.value,
            onChanged: (val) {
              value.setValue(val);
            },
          );
          }),
          Consumer<ExampleOneProvider>(builder : (context ,value,child){
            return Row(
            children: [
              Expanded(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: value.value),
                  ),
                  child: const Center(
                    child: Text('Container 1'),
                  ),
                ),
              ),

              Expanded(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: value.value),
                  ),
                  child: const Center(
                    child: Text('Container 2'),
                  ),
                ),
              ),
            ],
          );
         }),
        ],
      ),
    );
  }
}
