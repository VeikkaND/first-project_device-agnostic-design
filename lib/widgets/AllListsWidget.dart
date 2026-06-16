import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ListController.dart';
import '../Breakpoints.dart';

class AllListsWidget extends StatelessWidget {
  final listController = Get.find<ListController>();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return(
      Expanded(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return SizedBox(
              height: constraints.maxHeight,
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
                  : width > Breakpoints.tablet
                    ? GridView.count(
                      crossAxisCount: 2,
                      childAspectRatio: 4.5,
                      children: listController.lists.reversed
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
                        ).toList()
                      )
                    : ListView(
                      children: listController.lists.reversed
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
            );
          }
        )
      )
    );
  }
}