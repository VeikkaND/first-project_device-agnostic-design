import '../widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Center(
        child: Column(
          children: [
            Text("Shopping list manager"),
            ElevatedButton(
              onPressed: () => Get.toNamed("all"), 
              child: const Text("Browse all lists")
            ),
            ElevatedButton(
              onPressed: () => Get.toNamed("/new"), 
              child: const Text("New list")
            ),
          ],
        ),
      )
    );
  }
}