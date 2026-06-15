import 'controllers/ListController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/HomePage.dart';
import 'routes/NewListPage.dart';
import 'routes/AllListsPage.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

Future<void> main() async {
  await Hive.initFlutter();
  await Hive.openBox("storage");
  Get.lazyPut<ListController>(() => ListController());
  
  runApp(
    GetMaterialApp(
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page: () => HomePage()),
        GetPage(name: "/new", page: () => NewListPage()),
        GetPage(name: "/all", page: () => AllListsPage()),
      ],
    ),
  );
}

