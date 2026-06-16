import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ListController.dart';

class AllListsWidget extends StatelessWidget {
  final listController = Get.find<ListController>();

  @override
  Widget build(BuildContext context) {
    return(
      SizedBox(
        height: 400,
        child: Obx(
          () => listController.size == 0 
            ? Column(
                children: [
                  Text("No lists"),
                  ElevatedButton(
                    onPressed: () => Get.toNamed("/new"), 
                    child: const Text("Create a list")
                  )
                ],
              )
            : ListView(
              children: listController.lists
                .map(
                  (list) => SizedBox(
                    width: 200,
                    child: GestureDetector(
                      onTap: () {
                        Get.toNamed("/list/${list.id}");
                      },
                      child: Card(
                        child: ListTile(
                          title: Text(list.name),
                          subtitle: Text(list.time.toString()),
                          trailing: IconButton(
                            onPressed: () => listController.delete(list), 
                            icon: Icon(Icons.delete)
                          ),
                        ),
                      ),
                    ) 
                  )
                ).toList(),
              )
          )
      )
    );
  }
}