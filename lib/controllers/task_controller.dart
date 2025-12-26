import 'package:get/get.dart';
import 'package:kan_ban/common/app_globals.dart';
import '../common/app_shared_pref.dart';
import '../common/custom_functions.dart';
import '../models/task.dart';
import 'general_controller.dart';

class TaskController extends GetxController {
  var TAG = "TaskController.dart";
  final generalController = Get.find<GeneralController>();

  //
  int itemsPerPage = 100;
  int taskDataCurrentPage = 0;
  int taskDataLastPage = 1;
  RxList<TaskData> taskDataList = <TaskData>[].obs;
  bool DESC = true;
  TaskData? undoTaskData;
  TaskData? redoTaskData;

  // filter the tasks by status
  List<TaskData> filterTheTasksByStatus(
    List<TaskData> taskList,
    int index,
  ) {
    if (index < 0 || index >= AppGlobals.instance.statusList.length) {
      return [];
    }

    final status = AppGlobals.instance.statusList[index];

    return taskList.where((task) => task.status == status).toList();
  }

  // sort the tasks by created at
  List<TaskData> sortTasksByCreatedAt(List<TaskData> list, {String? order}) {
    final sortedList = List<TaskData>.from(list);

    if ((DESC && order == null) || (order == "ASC")) {
      if (order == null) DESC = !DESC;
      sortedList.sort((a, b) {
        final aDate = DateTime.tryParse(a.createdAt ?? '');
        final bDate = DateTime.tryParse(b.createdAt ?? '');

        if (aDate == null && bDate == null) return 0;
        if (aDate == null) return 1;
        if (bDate == null) return -1;

        return aDate.compareTo(bDate); // ASC
      });
    } else if ((!DESC && order == null) || (order == "DESC")) {
      if (order == null) DESC = !DESC;
      sortedList.sort((a, b) {
        final aDate = DateTime.tryParse(a.createdAt ?? '');
        final bDate = DateTime.tryParse(b.createdAt ?? '');

        if (aDate == null && bDate == null) return 0;
        if (aDate == null) return 1;
        if (bDate == null) return -1;

        return bDate.compareTo(aDate); // DESC
      });
    }

    return sortedList;
  }

  // undo edited task
  undoEditedTask() {
    if (undoTaskData?.id != null) {
      CustomFunctions.instance.hapticFeedback();
      final index = taskDataList.indexWhere((t) => t.id == undoTaskData?.id);
      if (index >= 0)
        redoTaskData = TaskData.fromJson(taskDataList[index]!.toJson());
      updateTask(undoTaskData!, name: "undo");
      undoTaskData = null;
    }
  }

  // redo edited task
  redoEditedTask() {
    if (redoTaskData?.id != null) {
      CustomFunctions.instance.hapticFeedback();
      final index = taskDataList.indexWhere((t) => t.id == redoTaskData?.id);
      if (index >= 0)
        undoTaskData = TaskData.fromJson(taskDataList[index]!.toJson());
      updateTask(redoTaskData!, name: "redo");
      redoTaskData = null;
    }
  }

  // db functions

  Future createTask(TaskData taskData) async {
    var funcTag = "createTask";
    var context = Get.context!;
    try {
      await generalController.showLoading();
      var response = await AppGlobals.instance.db.insertTask(
        taskData,
      );
      generalController.hideLoading();
      if (response > 0) {
        print("$TAG $funcTag response: ${response}");
        taskData.id = response;
        taskDataList.value.add(taskData);
        taskDataList.value = sortTasksByCreatedAt(taskDataList.value,
            order: DESC ? "DESC" : "ASC");
        taskDataList.refresh();
        Get.back();
        CustomFunctions.instance.showGetSnackBar(
          "assets/icons/alert.png",
          "Success",
          "Task created successfully.",
          "assets/icons/alert_cancel.png",
        );
        return true;
      } else {
        generalController.handleError("Task creation failed.", context,
            title: "Error");
      }
    } catch (e) {
      print("$TAG $funcTag error: $e");
      generalController.handleError(e, context, title: "Error");
    }
  }

  Future getTasksByPagination(
      {bool? callFromStart, int? page, int? lastPage}) async {
    var funcTag = "getTasks";
    var context = Get.context!;
    try {
      await generalController.showLoading();
      if (lastPage == null) {
        lastPage =
            await AppGlobals.instance.db.getTotalPages(limit: itemsPerPage);
        taskDataLastPage = lastPage;
        print("$TAG $funcTag lastPage: ${lastPage}");
      }
      var response = await AppGlobals.instance.db.getAllTasksByPagination(
          page: page ?? 1, limit: itemsPerPage, order: DESC ? "DESC" : "ASC");
      generalController.hideLoading();
      print("$TAG $funcTag taskDataCurrentPage: ${taskDataCurrentPage}");
      print("$TAG $funcTag taskDataLastPage: ${taskDataLastPage}");
      if (response.isNotEmpty) {
        taskDataCurrentPage = page ?? 1;
        if (callFromStart ?? false) {
          taskDataList.value = response;
        } else {
          taskDataList.value.addAll(response);
        }
        taskDataList.value =
            {for (final task in taskDataList) task.id: task}.values.toList();
        taskDataList.refresh();
        // print("$TAG $funcTag response: ${response}");
      } else {
        print("$TAG $funcTag response.length: ${response.length}");
        await generateDummyData();
      }
    } catch (e) {
      print("$TAG $funcTag error: $e");
      generalController.handleError(e, context, title: "Error");
    }
  }

  Future getAllTasks() async {
    var funcTag = "getAllTasks";
    var context = Get.context!;
    try {
      await generalController.showLoading();
      var response = await AppGlobals.instance.db
          .getAllTasks(order: DESC ? "DESC" : "ASC");
      generalController.hideLoading();
      if (response.isNotEmpty) {
        taskDataList.value = response;
        taskDataList.value =
            {for (final task in taskDataList) task.id: task}.values.toList();
        taskDataList.refresh();
        // print("$TAG $funcTag response: ${response}");
      } else {
        print("$TAG $funcTag response.length: ${response.length}");
        await generateDummyData();
      }
    } catch (e) {
      print("$TAG $funcTag error: $e");
      generalController.handleError(e, context, title: "Error");
    }
  }

  Future updateTask(TaskData taskData, {String? name}) async {
    var funcTag = "updateTask";
    var context = Get.context!;
    try {
      await generalController.showLoading();
      var response = await AppGlobals.instance.db.updateTask(
        taskData,
      );
      generalController.hideLoading();
      if (response > 0) {
        print("$TAG $funcTag response: ${response}");
        final index = taskDataList.indexWhere((t) => t.id == taskData.id);
        if (index >= 0) taskDataList[index] = taskData;
        taskDataList.refresh();
        if (name == null) Get.back();
        CustomFunctions.instance.showGetSnackBar(
          "assets/icons/alert.png",
          "Success",
          "Task ${name ?? "updated"} successfully.",
          "assets/icons/alert_cancel.png",
        );
        return true;
      } else {
        generalController.handleError("Task update failed.", context,
            title: "Error");
      }
    } catch (e) {
      print("$TAG $funcTag error: $e");
      generalController.handleError(e, context, title: "Error");
    }
  }

  Future deleteTask(TaskData taskData) async {
    var funcTag = "deleteTask";
    var context = Get.context!;
    try {
      await generalController.showLoading();
      var response = await AppGlobals.instance.db.deleteTask(
        taskData.id ?? 0,
      );
      generalController.hideLoading();
      if (response > 0) {
        print("$TAG $funcTag response: ${response}");
        taskDataList.removeWhere((task) => task.id == taskData.id);
        taskDataList.refresh();
        return true;
      } else {
        generalController.handleError("Task deletion failed.", context,
            title: "Error");
      }
    } catch (e) {
      print("$TAG $funcTag error: $e");
      generalController.handleError(e, context, title: "Error");
    }
  }

  generateDummyData() async {
    bool result = await AppSharedPref.instance.getIsAppRunFirstTime();
    if (result) {
      AppSharedPref.instance.setIsAppRunFirstTime(false);
      await CustomFunctions.instance.generateDummyTasks();
      await getTasksByPagination(page: taskDataCurrentPage + 1);
    }
  }
}
