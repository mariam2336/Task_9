import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../shared/todo_cubit.dart';

Widget defaultButton({
  double radius = 10,
  double width = double.infinity,
  Color color = Colors.blue,
  required String text,
  required Function() function,
}) => Container(
  width: width,
  decoration: BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(radius),
  ),
  child: MaterialButton(onPressed: function, child: Text(text)),
);

Widget defaultTextFormField({
  required TextEditingController controller,
  required String label,
  required Icon prefixIcon,
  required FormFieldValidator validatorFunction,
  Icon? suffix,
  TextInputType type = TextInputType.text,
  bool isPassword = false,
  Function()? onTapFuncation,
}) => TextFormField(
  onTap: onTapFuncation,
  obscureText: isPassword,
  controller: controller,
  keyboardType: type,
  validator: validatorFunction,
  decoration: InputDecoration(
    prefixIcon: prefixIcon,
    labelText: label,
    suffixIcon: suffix,
    border: OutlineInputBorder(),
  ),
);
/*
Widget defaultTextFormField({
  required Icon prefixIcon,
  required String text,
  TextInputType keyboardType = TextInputType.text,
}) => TextFormField(
  controller: TextEditingController(),
  keyboardType: keyboardType,
  decoration: InputDecoration(
    prefixIcon: prefixIcon,
    labelText: text,
    border: OutlineInputBorder(),
  ),
);
*/
TextButton buildTextButton({
  required String text,
  required VoidCallback function,
}) {
  return TextButton(onPressed: function, child: Text(text));
}

// custom widget
Widget taskItem(Map model, BuildContext context) {
  var cubit = BlocProvider.of<ToDoCubit>(context);
  return Dismissible(
    key: Key(model['id'].toString()),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Color(0xffebddff),
            child: Text(
              "${model["time"]}",
              style: TextStyle(
                color: Colors.black45,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${model["title"]}",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                SizedBox(height: 8),
                Text(
                  "${model["date"]}",
                  style: TextStyle(color: Colors.black54, fontSize: 16),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              cubit.updateDatabase(status: "done", id: model['id']);
            },
            icon: Icon(Icons.check_box, color: Colors.green),
          ),
          IconButton(
            onPressed: () {
              cubit.updateDatabase(status: "archive", id: model['id']);
            },
            icon: Icon(Icons.archive),
          ),
        ],
      ),
    ),
    onDismissed: (direction) {
      cubit.deleteeDatabase(id: model['id']);
    },
  );
}
