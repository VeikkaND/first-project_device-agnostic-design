import 'package:get/get.dart';
import 'controllers/ListController.dart';

class ShoppingListBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ListController>(() => ListController());
  }
}