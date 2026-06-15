import 'package:first_course_project/models/ShoppingList.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class ListController {
  final storage = Hive.box("storage");

  RxList lists;

  ListController(): lists = [].obs {
    if(storage.get("lists") == null) {
      storage.put("lists", []);
    }
    
    lists.value = storage
      .get("lists")
      .map((list) => ShoppingList.fromJson(list))
      .toList();
  }

  void _save() {
    storage.put(
      "lists", 
      lists.map((list) => list.toJson()).toList(),
    );
  }

  void add(ShoppingList list) {
    lists.add(list);
    _save();
  }

  void changeCompleted(String listName, String itemName) {
    final list = lists.firstWhere(
      (list) => list.name == listName,
    );
    final item = list.items.firstWhere(
      (item) => item.name == itemName,
    );
    item.isCompleted.value = !item.isCompleted.value;

    lists.refresh();
    _save();
  }

  void delete(ShoppingList list) {
    lists.remove(list);
    lists.refresh();
    _save();
  }

  int get size => lists.length;
  
}