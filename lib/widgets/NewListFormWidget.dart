import 'package:first_course_project/controllers/ListController.dart';
import 'package:first_course_project/models/Item.dart';
import 'package:first_course_project/models/ShoppingList.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../Breakpoints.dart';

class NewListFormWidget extends  StatelessWidget {
  static final _formKey = GlobalKey<FormBuilderState>();
  final listController = Get.find<ListController>();
  final fields;

  NewListFormWidget(): fields = <int>[0].obs;

  void _addField() {
    fields.add(fields.length);
  }

  void _removeField() {
    if(fields.length > 1) {
      fields.removeLast();
    }
  }

  List<Item> getItems() {
    List<Item> items = [];

    for (var id in fields) {
      String name = _formKey.currentState!.value["item_${id}_name"];
      String amount = _formKey.currentState!.value["item_${id}_amount"] ?? "";
      Item item = Item(name, amount, false);
      items.add(item);
    }

    return items;
  }

  void _submit() {
    if(_formKey.currentState!.saveAndValidate()) {
      var uuid = Uuid();
      ShoppingList list = ShoppingList(
        _formKey.currentState!.value["name"],
        uuid.v1(),
        DateTime.now(),
        getItems()
      );

      listController.add(list);
      _formKey.currentState?.reset();
      Get.toNamed("/list/${list.id}");
    }
  }

  @override
  Widget build(BuildContext context) {
    DateTime time = DateTime.now();
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return FormBuilder(
      key: _formKey,
      child: Column(
          children: [
            Text("New shopping list"),
            FormBuilderTextField(
              name: "name",
              initialValue: "List ${time.year}-${time.month}-${time.day} ${time.hour}:${time.minute.toString().padLeft(2, "0")}",
              autovalidateMode: AutovalidateMode.always,
              validator: FormBuilderValidators.required(),
              decoration: InputDecoration(
                labelText: "List name (required)"
              ),
            ),
            Expanded(
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    return SizedBox(
                      height: constraints.maxHeight,
                      child: Obx(
                        () => ListView(
                          shrinkWrap: true,
                          children: [
                            ...fields.map(
                              (id) => Row(
                                spacing: width < Breakpoints.tablet
                                ? 25
                                : 75,
                                children: [
                                  Expanded(
                                    flex: 7,
                                    child: FormBuilderTextField(
                                      name: "item_${id}_name",
                                      autovalidateMode: AutovalidateMode.always,
                                      validator: FormBuilderValidators.required(),
                                      decoration: InputDecoration(
                                        labelText: "Item name (required)",
                                        helperText: " ",
                                      ),
                                    )
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: FormBuilderTextField(
                                      name: "item_${id}_amount",
                                      decoration: InputDecoration(
                                        labelText: "Amount (optional)",
                                        helperText: " ",
                                      ),
                                    )
                                  ),
                                ],
                              )
                            )
                          ],
                        ),
                      )
                    );
                  }
                )
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 15.0),
              child: Row(
                spacing: 15,
                children: [
                  ElevatedButton.icon(
                    onPressed: _addField,
                    icon: Icon(Icons.add),
                    label: Text("New item")
                  ),
                  ElevatedButton.icon(
                    onPressed: _removeField, 
                    icon: Icon(Icons.remove),
                    label: Text("Remove item")
                  ),
                ],
              ),
            ),
            
            ElevatedButton(onPressed: _submit, child: Text("Create"))
          ],
        )
    );
  }
}