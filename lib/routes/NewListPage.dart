import '../widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import '../widgets/NewListFormWidget.dart';


class NewListPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Center(
        child: NewListFormWidget(),
      )
    );
  }
}