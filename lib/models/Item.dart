import 'package:get/get.dart';

class Item {
  String name;
  String amount;
  RxBool isCompleted;

  Item(this.name, this.amount, bool isCompleted) : isCompleted = isCompleted.obs;

  Map toJson() => {
    "name": name,
    "amount": amount,
    "isCompleted": isCompleted.value,
  };

  factory Item.fromJson(Map json) {
    return Item(json["name"], json["amount"], json["isCompleted"]);
  }
}