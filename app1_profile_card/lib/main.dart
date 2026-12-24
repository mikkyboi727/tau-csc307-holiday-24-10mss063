import 'package:flutter/material.dart';
import 'profile_screen.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatefulWidget {
  const ProfileApp({super.key});
  @override
  State<ProfileApp> createState() => _ProfileAppState();
}

class _ProfileAppState extends State<ProfileApp> {
  bool _dark = false;

  ThemeData _theme(Brightness b) => ThemeData(
      colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B6B53), brightness: b));

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _theme(Brightness.light),
        darkTheme: _theme(Brightness.dark),
        themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
        home: ProfileScreen(
            isDark: _dark, onToggle: (v) => setState(() => _dark = v)),
      );
}
