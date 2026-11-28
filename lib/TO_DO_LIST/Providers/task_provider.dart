// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:movie/TO_DO_LIST/Models/task_models.dart';
// import 'package:movie/TO_DO_LIST/Services/task_services.dart';

// class TaskProvider extends ChangeNotifier {
//   ToDoList? todo;
//   Future<void> get() async {
//     todo = await TaskServices.get();
//     notifyListeners();
//   }

//   Future<void> update({required int id, required String title}) async {
//     await TaskServices.update(id: id, title: title);
//    await get();
//   }

//   Future<void> add({required String title}) async {
//     await TaskServices.add(title: title);
//    await get();
//   }

//   Future<void> delete({required int id}) async {
//     await TaskServices.delete(id: id);
//    await get();
//   }
// }
import 'package:flutter/material.dart';
import 'package:movie/TO_DO_LIST/Models/task_models.dart';
import 'package:movie/TO_DO_LIST/Services/task_services.dart';

class TaskProvider extends ChangeNotifier {
  TasksModel? datamodel;

  Future<void> getAllData() async {
    datamodel = await TaskService.getData();
    notifyListeners();
  }

  Future<void> addTask(String newTask) async {
    await TaskService.addItem(newTask: newTask);

    await getAllData();
  }

  Future<void> deleteTask(int id) async {
    await TaskService.deleteItem(id: id);

    await getAllData();
  }

  Future<void> updateTask({required int id, required String title}) async {
    await TaskService.updateItem(id: id, title: title);

    await getAllData();
  }
}
