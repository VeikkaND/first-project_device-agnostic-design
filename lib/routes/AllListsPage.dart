import 'package:flutter/material.dart';
import '../widgets/AllListsWidget.dart';

class AllListsPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return(
      Scaffold(
        body: Column(
          children: [
            Text("All shopping lists"),
            AllListsWidget()
          ],
        )
      )
    );
  }
}