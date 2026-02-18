import 'package:flutter/material.dart';
import 'package:flutter_application_1/screen/login_screen.dart';
import 'package:provider/provider.dart';
// import 'package:flutter_application_1/stateful_widget_screen.dart';
// import 'why_provider.dart';
// import 'package:flutter_application_1/stateless_widget_screen.dart';
// import 'package:flutter_application_1/screen/count_example.dart';
import 'package:flutter_application_1/provider/count_proider.dart';
// import 'package:flutter_application_1/screen/example_one.dart';
import 'package:flutter_application_1/provider/example_one_provider.dart'; 
// import 'package:flutter_application_1/screen/favourite/favourite_screen.dart';
import 'package:flutter_application_1/provider/favourite_provider.dart';
// import 'package:flutter_application_1/screen/favourite/login.dart';
import 'package:flutter_application_1/provider/auth_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ExampleOneProvider()),
        ChangeNotifierProvider(create: (_) => CountProvider()),
        ChangeNotifierProvider(create: (_) => FavouriteItemProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      // create: (_) => CountProvider(),
      child: MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginScreen(),
      ),
    );
  }
}