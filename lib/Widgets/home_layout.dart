import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../Components/components.dart';
import '../shared/todo_cubit.dart' show ToDoCubit;
import '../shared/todo_state.dart' show ToDoStates;


//create database
//open Database
//insert to Database
//get from Database
//update in Database
//delete in Database

class HomeLayout extends StatelessWidget {
  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formKey = GlobalKey<FormState>();
  var titleController = TextEditingController();
  var dateController = TextEditingController();
  var timeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<ToDoCubit>(context);

    return BlocConsumer<ToDoCubit, ToDoStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          key: scaffoldKey,
          appBar: AppBar(
            backgroundColor: Color(0xffebddff),
            title: Text(cubit.titles[cubit.currrentIndex]),
          ),
          body: cubit.newtasks.length > 0
              ? cubit.screens[cubit.currrentIndex]
              : Center(child: CircularProgressIndicator()),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: cubit.currrentIndex,
            onTap: (index) {
              cubit.changeNaBar(index);
              // setState(() {
              //   currrentIndex = index;
              // });
            },
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.menu), label: "tasks"),
              BottomNavigationBarItem(
                icon: Icon(Icons.check_box_outlined),
                label: "Done",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.archive_outlined),
                label: "Archived",
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              if (cubit.isShowbottomSheet == false) {
                titleController.clear();
                timeController.clear();
                dateController.clear();

                scaffoldKey.currentState!
                    .showBottomSheet((context) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          defaultTextFormField(
                            controller: titleController,
                            label: "Title",
                            prefixIcon: Icon(Icons.title),
                            validatorFunction: (value) {
                              if (value.isEmpty) {
                                return "this is required";
                              }
                            },
                          ),
                          SizedBox(height: 10),
                          defaultTextFormField(
                            controller: dateController,
                            onTapFuncation: () {
                              showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime.parse("2028-06-06"),
                              )
                                  .then((value) {
                                dateController.text =
                                "${value!.year}-${value.month}- ${value.day}";
                              })
                                  .catchError((e) {
                                print("this error $e");
                              });
                            },
                            label: "Date",
                            prefixIcon: Icon(Icons.date_range),
                            validatorFunction: (value) {
                              if (value.isEmpty) {
                                return "this is required";
                              }
                            },
                          ),
                          SizedBox(height: 10),
                          defaultTextFormField(
                            controller: timeController,
                            onTapFuncation: () {
                              showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.now(),
                              )
                                  .then((value) {
                                timeController.text = value!.format(
                                  context,
                                );
                              })
                                  .catchError((e) {
                                print("this is error in time $e");
                              });
                            },
                            label: "Time",
                            prefixIcon: Icon(Icons.watch_later_outlined),
                            validatorFunction: (value) {
                              if (value.isEmpty) {
                                return "this is required";
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                })
                    .closed
                    .then((value) {
                  cubit.changeBottomSheet(Icon(Icons.edit), false);
                });
                cubit.changeBottomSheet(Icon(Icons.add), true);
              } else {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(context);
                  cubit.changeBottomSheet(Icon(Icons.edit), false);
                  cubit.insertDatabase(
                    title: titleController.text,
                    date: dateController.text,
                    time: timeController.text,
                  );
                }
              }
            },
            child: cubit.IconFab,
          ),
        );
      },
    );
  }
}
