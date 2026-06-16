import '../controllers/ListController.dart';
import '../widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Breakpoints.dart';

class HomePage extends StatelessWidget {
  final listController = Get.find<ListController>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return CustomScaffold(
      child: Center(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 15.0),
              child: Text(
                "Shopping List Manager", 
                style: TextStyle(fontSize: width > Breakpoints.phone
                ? 35.0
                : 25.0
                ),
              ),
            ),
            
            if(listController.size > 0) 
              Text(
                "${listController.size} lists created",
                style: TextStyle(fontSize: 20.0),
              ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: ElevatedButton.icon(
                onPressed: () => Get.toNamed("all"), 
                icon: Icon(Icons.list),
                label: const Text("Browse all lists")
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: ElevatedButton.icon(
                onPressed: () => Get.toNamed("/new"),
                icon: Icon(Icons.add), 
                label: const Text("New list")
              ),
            ),
            
            
          ],
        ),
      )
    );
  }
}