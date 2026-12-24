import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0B6B53)),
      home: const HomeScreen(),
    ));
