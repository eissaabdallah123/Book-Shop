import 'package:flutter/material.dart';
import 'package:library_app/screens/splash_page.dart';
//import 'package:library_app/screens/log_in_page.dart';
//import 'package:library_app/screens/splash_page.dart';
//import 'package:library_app/screens/user_page.dart';
import 'package:provider/provider.dart';
import 'package:library_app/providers/library_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => LibraryProvider(),
      child: const LibraryApp(),
    ),
  );
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashPage());
  }
}
