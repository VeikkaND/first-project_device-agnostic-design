import '../models/ShoppingList.dart';
import 'package:get/get.dart';
import '../widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import '../controllers/ListController.dart';

class ListPage extends StatelessWidget {
  final listController = Get.find<ListController>();

  @override
  Widget build(BuildContext context) {
    var id = Get.parameters["id"];
    final shoppingList = listController.lists.firstWhere(
      (list) => list.id == id
    );
    ShoppingList list = ShoppingList(
      shoppingList.name,
      shoppingList.id, 
      shoppingList.time, 
      shoppingList.items
    );

    return CustomScaffold (
      child:
      Column(
        children: [
          Text(list.name),
          Text("Created at: ${list.time.toString()}"),
          Expanded(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                return SizedBox(
                  height: constraints.maxHeight,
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
                        )
                      )
                      .toList()
                  )
                );
              }
            ),
          )
        ],
      ),
    );
  }
}