import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../Components/components.dart';
import '../shared/todo_cubit.dart' show ToDoCubit;
import '../shared/todo_state.dart' show ToDoStates;

class NewTasks extends StatelessWidget {
  const NewTasks({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<ToDoCubit>(context);

    return BlocConsumer<ToDoCubit, ToDoStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return ListView.separated(
          itemBuilder: (context, index) =>
              taskItem(cubit.newtasks[index], context),
          separatorBuilder: (context, index) =>
              Container(height: 1, width: double.infinity, color: Colors.grey),
          itemCount: cubit.newtasks.length,
        );
      },
    );
  }
}
