class Item {
  String name;
  String amount;
  bool isCompleted;

  Item(this.name, this.amount, this.isCompleted);

  Map toJson() => {
    "name": name,
    "amount": amount,
    "isCompleted": isCompleted,
  };

  factory Item.fromJson(Map json) {
    return Item(json["name"], json["amount"], json["isCompleted"]);
  }
}