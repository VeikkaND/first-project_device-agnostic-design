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
        child: ListView(
          children: listController.lists
            .map(
              (list) => SizedBox(
                width: 200,
                child: GestureDetector(
                  onTap: () {
                    Get.toNamed("/list/${list.name}");
                  },

                  child: Card(
                    child: ListTile(
                      title: Text(list.name),
                      subtitle: Text(list.time.toString()),
                    ),
                  ),
                ) 
                
              )
                
            ).toList(),
        )
      )
    );
  }
}