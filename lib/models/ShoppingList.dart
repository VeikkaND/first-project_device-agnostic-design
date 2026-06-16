import 'Item.dart';

class ShoppingList {
  String name;
  String id;
  DateTime time;
  List<Item> items;

  ShoppingList(this.name, this.id, this.time, this.items);

  Map toJson() => {
    "name": name,
    "id": id,
    "time": time.toIso8601String(),
    "items": items.map((item) => item.toJson()).toList(),
  };

  factory ShoppingList.fromJson(Map json) {
    return ShoppingList(
      json["name"],
      json["id"], 
      DateTime.parse(json["time"]),
      (json["items"] as List)
        .map((item) => Item.fromJson(item))
        .toList()
    );
  }
}