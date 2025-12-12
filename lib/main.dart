import 'package:flutter/material.dart';
import 'package:hungry/features/auth/view/signup_view.dart';
import 'package:hungry/root/root.dart';
import 'package:hungry/root/tst.dart';
import 'package:hungry/splash.dart';

import 'features/auth/view/login_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: Root(),
    );
  }
}
