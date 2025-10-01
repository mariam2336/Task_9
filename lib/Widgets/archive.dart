import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Components/components.dart';
import '../shared/todo_cubit.dart';
import '../shared/todo_state.dart';

class ArchiveTasks extends StatelessWidget {
  const ArchiveTasks({super.key});
  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<ToDoCubit>(context);

    return BlocConsumer<ToDoCubit, ToDoStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return ListView.separated(
          itemBuilder: (context, index) =>
              taskItem(cubit.Archivetasks[index], context),
          separatorBuilder: (context, index) =>
              Container(height: 1, width: double.infinity, color: Colors.grey),
          itemCount: cubit.Archivetasks.length,
        );
      },
    );
  }
}
