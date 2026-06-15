import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';

class NewListFormWidget extends  StatelessWidget {
  static final _formKey = GlobalKey<FormBuilderState>();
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

  void _submit() {
    _formKey.currentState?.saveAndValidate();
    print(_formKey.currentState?.value);
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: _formKey,
      child: Column(
        children: [
          Text("New shopping list"),
          FormBuilderTextField(name: "name"),
          Obx(
            () => Column(
              children: [
                ...fields.map(
                  (id) => Row(
                    children: [
                      Expanded(
                        child: FormBuilderTextField(
                          name: "item_${id}_name",
                          decoration: InputDecoration(
                            labelText: "Item ${id + 1}"
                          ),
                        )
                      ),
                      Expanded(
                        child: FormBuilderTextField(
                          name: "item_${id}_amount",
                          decoration: InputDecoration(
                            labelText: "amount"
                          ),
                        )
                      ),
                    ],
                  )
                  
                )
              ],
            )
          ),
          Row(children: [
            ElevatedButton(onPressed: _addField, child: Text("Add")),
            ElevatedButton(onPressed: _removeField, child: Text("Remove")),
            ],
          ),
          ElevatedButton(onPressed: _submit, child: Text("Create"))
        ],
      )
    );
  }
}