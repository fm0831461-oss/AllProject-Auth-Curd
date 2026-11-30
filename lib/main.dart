import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Provider/auth_provider.dart';
import 'package:movie/E-commerce/Provider/card_provider.dart';
import 'package:movie/E-commerce/Provider/product_provide.dart';
import 'package:movie/E-commerce/Screens/login_screen.dart';
import 'package:movie/E-commerce/Screens/sign_up_screen.dart';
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
        ChangeNotifierProvider(create: (context) => CardProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvide()),

        ChangeNotifierProvider(create: (context) => MovieProviders()),
        ChangeNotifierProvider(create: (context) => AuthProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: LoginScreen(),
      ),
    );
  }
}
