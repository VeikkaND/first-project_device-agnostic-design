import '../models/ShoppingList.dart';
import 'package:get/get.dart';
import '../widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import '../controllers/ListController.dart';
import '../Breakpoints.dart';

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
    final width = MediaQuery.of(context).size.width;

    return CustomScaffold (
      child:
      Column(
        children: [
          Text(
            list.name,
            style: TextStyle(fontSize: width > Breakpoints.phone
            ? 35.0
            : 25.0
            ),
          ),
          Text("Created at: ${list.time.toString()}"),
          Expanded(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                return SizedBox(
                  height: constraints.maxHeight,
                  child: width > Breakpoints.tablet
                  ? GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 4.5,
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
                  : ListView(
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