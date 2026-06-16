import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/HomePage.dart';
import 'routes/NewListPage.dart';
import 'routes/AllListsPage.dart';
import 'routes/ListPage.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'Bindings.dart';

Future<void> main() async {
  await Hive.initFlutter();
  await Hive.openBox("storage");
  
  
  runApp(
    GetMaterialApp(
      initialRoute: "/",
      getPages: [
        GetPage(
          name: "/", 
          page: () => HomePage(),
          binding: ShoppingListBinding(),
        ),
        GetPage(
          name: "/new", 
          page: () => NewListPage(),
          binding: ShoppingListBinding(),
        ),
        GetPage(
          name: "/all", 
          page: () => AllListsPage(), 
          binding: ShoppingListBinding(),
        ),
        GetPage(
          name: "/list/:id",
          page: () => ListPage(),
          binding: ShoppingListBinding(),
        )
      ],
    ),
  );
}

