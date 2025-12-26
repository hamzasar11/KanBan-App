import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/app_colors.dart';
import '../../common/app_globals.dart';
import '../../common/app_text_styles.dart';
import '../../common/custom_functions.dart';
import '../../controllers/task_controller.dart';
import '../../widgets/shadow_container.dart';
import '../../widgets/status_cell.dart';
import '../add/new_task.dart';

class BoardScreen extends StatefulWidget {
  const BoardScreen({Key? key}) : super(key: key);

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen> {
  var TAG = "BoardScreen.dart";
  final taskController = Get.find<TaskController>();

  setData() {
    Future.microtask(() async {
      await taskController.getTasksByPagination(
          page: taskController.taskDataCurrentPage + 1);
      setState(() {});
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.instance.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(
              height: 5,
            ),
            topBar(),
            SizedBox(
              height: 15,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: AppGlobals.instance.statusList.length,
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(20, 1, 20, 20),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Obx(
                    () => StatusCell(
                      taskDataList: taskController.filterTheTasksByStatus(
                        taskController.taskDataList.value,
                        index,
                      ),
                      index: index,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: faButton(),
    );
  }

  topBar() {
    return Container(
      padding: AppGlobals.instance.screensPadding,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${CustomFunctions.instance.getCurrentDayName()}",
                  style: AppTextStyles.instance.w700S22(
                    color: AppColors.instance.blackColor,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: 1,
                ),
                Text(
                  "${CustomFunctions.instance.getCurrentDate()}",
                  style: AppTextStyles.instance.w400S12(
                    color: AppColors.instance.blackColor,
                  ),
                  textAlign: TextAlign.start,
                ),
              ],
            ),
          ),
          SizedBox(
            width: 10,
          ),
          ShadowContainer(
            height: 30,
            width: 30,
            radius: 100,
            bgColor: AppColors.instance.primaryColor,
            child: Icon(
              Icons.sort,
              size: 22,
              color: AppColors.instance.whiteColor,
            ),
            onTap: () async {
              CustomFunctions.instance.hapticFeedback();
              taskController.taskDataList.value = taskController
                  .sortTasksByCreatedAt(taskController.taskDataList.value);
              taskController.taskDataList.refresh();
            },
          ),
          SizedBox(
            width: 10,
          ),
          ShadowContainer(
            height: 30,
            width: 30,
            radius: 100,
            bgColor: AppColors.instance.primaryColor,
            child: Icon(
              Icons.undo,
              size: 22,
              color: AppColors.instance.whiteColor,
            ),
            onTap: () {
              taskController.undoEditedTask();
            },
          ),
          SizedBox(
            width: 10,
          ),
          ShadowContainer(
            height: 30,
            width: 30,
            radius: 100,
            bgColor: AppColors.instance.primaryColor,
            child: Icon(
              Icons.redo,
              size: 22,
              color: AppColors.instance.whiteColor,
            ),
            onTap: () {
              taskController.redoEditedTask();
            },
          ),
        ],
      ),
    );
  }

  faButton() {
    return Container(
      padding: EdgeInsets.all(2),
      child: ShadowContainer(
        radius: 100,
        bgColor: AppColors.instance.primaryColor,
        child: Container(
          padding: EdgeInsets.fromLTRB(10, 10, 15, 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add,
                size: 25,
                color: AppColors.instance.whiteColor,
              ),
              Text(
                'New Task'.toUpperCase(),
                style: AppTextStyles.instance.w700S16(
                  color: AppColors.instance.whiteColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        onTap: () {
          Get.to(() => NewTask());
        },
      ),
    );
  }
}
