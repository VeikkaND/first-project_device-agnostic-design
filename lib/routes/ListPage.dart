import '../models/ShoppingList.dart';
import 'package:get/get.dart';
import '../widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import '../controllers/ListController.dart';

class ListPage extends StatelessWidget {
  final listController = Get.find<ListController>();

  @override
  Widget build(BuildContext context) {
    var name = Get.parameters["name"];
    final shoppingList = listController.lists.firstWhere(
      (list) => list.name == name
    );
    ShoppingList list = ShoppingList(
      shoppingList.name, 
      shoppingList.time, 
      shoppingList.items
    );

    return CustomScaffold (
      child: Column(
        children: [
          Text(list.name),
          Text("Created at: ${list.time.toString()}"),
          SizedBox(
            height: 400,
            child: ListView(
              children: list.items
                .map(
                  (item) => Card(
                    child: ListTile(
                      title: Text(item.name),
                      subtitle: Text(item.amount),
                      trailing: Obx(
                        () => Checkbox(
                          value: item.isCompleted.value,
                          onChanged: (_) {
                            listController.changeCompleted(
                              list.name, 
                              item.name
                            );
                          }
                        ),
                      )
                    ),
                  ))
                .toList()
            )
          )
        ],
      ),
    );
  }
}