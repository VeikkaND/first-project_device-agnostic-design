import '../controllers/ListController.dart';
import '../widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  final listController = Get.find<ListController>();

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Center(
        child: Column(
          children: [
            Text("Shopping List Manager"),
            if(listController.size > 0) 
              Text("${listController.size} lists created"),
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