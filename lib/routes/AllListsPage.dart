import 'package:first_course_project/widgets/CustomScaffold.dart';
import 'package:flutter/material.dart';
import '../widgets/AllListsWidget.dart';
import '../Breakpoints.dart';

class AllListsPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return(
      CustomScaffold(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(
                "All Shopping Lists",
                style: TextStyle(fontSize: width > Breakpoints.phone
                ? 35.0
                : 25.0
                ),
              ),
            ),
            
            AllListsWidget()
          ],
        )
      )
    );
  }
}