import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class ListController {
  final storage = Hive.box("storage");

  RxList lists;

  ListController(): lists = [].obs {
    lists.value = storage.get("lists") ?? [];
  }
  
}