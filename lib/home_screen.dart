// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final String token; // accept token as a required parameter

  const HomeScreen({super.key, required this.token});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String token;

  @override
  void initState() {
    super.initState();
    token = widget.token; // initialize token from widget parameter
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 162, 146, 189),
        title: const Text('Home Screen'),
      ),
      body: Center(child: Text('token: $token', textScaleFactor: 2)),
    );
  }
}
