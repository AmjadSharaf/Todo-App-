import 'package:flutter/material.dart';
import 'package:todo/core/di/injection.dart';

import 'package:todo/core/routing.dart';

import 'package:injectable/injectable.dart';

@InjectableInit()
void main() {
  configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,

      routerConfig: appRouter,
    );
  }
}
