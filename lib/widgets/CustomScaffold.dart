import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomScaffold extends StatelessWidget {
  final Widget child;

  CustomScaffold({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping list manager"),
        actions: [
          
        ],
      ),
      body: Center(
        child: SizedBox(
          width: 960,
          child: child,
        ),
      ),
    );
  }
}