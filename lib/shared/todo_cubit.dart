import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart';
import 'package:untitled1/shared/todo_state.dart' show ToDoStates, InitToDoStates, ChangeNaBarStates, ChangeBottomSheetStates, createDbStates, GetStates;


import '../Widgets/archive.dart';
import '../Widgets/done.dart';
import '../Widgets/new_task.dart';

class ToDoCubit extends Cubit<ToDoStates> {
  ToDoCubit() : super(InitToDoStates());

  int currrentIndex = 0;

  // bool isShowbottomSheet = false;
  List<Widget> screens = [NewTasks(), DoneTasks(), ArchiveTasks()];
  List titles = ["New Tasks", "Done Tasks", "Archived Tasks"];
  bool isShowbottomSheet = false;
  Icon IconFab = Icon(Icons.edit);

  late Database database;
  List<Map> newtasks = [];
  List<Map> Donetasks = [];
  List<Map> Archivetasks = [];

  void changeNaBar(int index) {
    currrentIndex = index;
    emit(ChangeNaBarStates());
  }

  void changeBottomSheet(Icon icon, bool isShowSheet) {
    IconFab = icon;
    isShowbottomSheet = isShowSheet;
    emit(ChangeBottomSheetStates());
  }

  void CreateDatabase() {
    openDatabase(
      'todo.db',
      version: 1,
      onCreate: (db, version) {
        db
            .execute(
          "CREATE TABLE tasks(id INTEGER PRIMARY KEY, title TEXT, date TEXT, time TEXT, status TEXT)",
        )
            .then((value) {
          print("created Database");
          emit(createDbStates());
        })
            .catchError((error) {
          print("here error is : $error");
        });
      },
      onOpen: (db) {
        print("Opened Database");
        getFromDatabase(db: db);
        emit(GetStates());
      },
    ).then((value) {
      database = value;
      emit(createDbStates());
    });
  }

  void insertDatabase({
    required String title,
    required String date,
    required String time,
  }) async {
    await database.transaction((txn) async {
      return txn
          .rawInsert(
        "INSERT INTO tasks(title, date, time, status) VALUES('$title' ,'$date', '$time', 'new task')",
      )
          .then((value) {
        print("inserted success and id is $value");

        getFromDatabase(db: database);
      })
          .catchError((error) {
        print("this is error: $error");
      });
    });
  }

  Future<void> getFromDatabase({required db}) {
    newtasks = [];
    Donetasks = [];
    Archivetasks = [];

    return db
        .rawQuery('SELECT * FROM tasks')
        .then((value) {
      value.forEach((element) {
        if (element['status'] == 'new task') {
          newtasks.add(element);
        } else if (element['status'] == 'done') {
          Donetasks.add(element);
        } else {
          Archivetasks.add(element);
        }
      });

      emit(GetStates());
    })
        .catchError((error) {
      print("Error while fetching data: $error");
    });
  }

  void updateDatabase({required String status, required int id}) {
    database
        .rawUpdate('UPDATE tasks SET status = ? WHERE id = ?', [
      status,id
    ])
        .then((value) {
      getFromDatabase(db: database);
    });
  }

  void deleteeDatabase({required int id}) {
    database.rawDelete('DELETE FROM tasks WHERE id = ?', ['$id']).then((value) {
      getFromDatabase(db: database);
    });
  }
}



