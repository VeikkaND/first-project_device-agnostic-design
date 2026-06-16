import 'package:first_course_project/widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import '../widgets/AllListsWidget.dart';

class AllListsPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return(
      CustomScaffold(
        child: Column(
          children: [
            Text("All shopping lists"),
            AllListsWidget()
          ],
        )
      )
    );
  }
}