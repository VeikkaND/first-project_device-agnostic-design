import 'package:flutter/material.dart';
import '../widgets/NewListFormWidget.dart';


class NewListPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: NewListFormWidget(),
      )
    );
  }
}