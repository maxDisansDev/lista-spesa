// ignore_for_file: unused_import, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:lista_spesa/pages/home.dart';
import 'package:lista_spesa/pages/saved_list.dart';
import 'package:lista_spesa/pages/settings.dart';
import 'package:lista_spesa/util/theme.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      initialRoute: '/homepage',
      routes: {
        '/homepage': (context) => const HomePage(),
        '/saved_list': (context) => const SavedList(),
        '/settings': (context) => const Settings(),
      },
      home: HomePage(),
    );
  }
}