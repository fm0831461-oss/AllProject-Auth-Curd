import 'package:flutter/material.dart';
import 'package:movie/Library/Provider/auth_provider.dart';
import 'package:movie/Library/Provider/lib_provider.dart';
import 'package:movie/Library/Screens/sign_up_screen.dart';

import 'package:movie/Movie/providers/movie_providers.dart';

import 'package:movie/TO_DO_LIST/Providers/task_provider.dart';

import 'package:provider/provider.dart';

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
        ChangeNotifierProvider(create: (context) => TaskProvider()),
        ChangeNotifierProvider(create: (context) => MovieProviders()),
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => LibProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SignUpScreen(),
      ),
    );
  }
}
