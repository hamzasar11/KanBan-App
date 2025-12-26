import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kan_ban/common/custom_functions.dart';
import 'package:kan_ban/models/task.dart';
import 'package:kan_ban/widgets/task_cell.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:sizer/sizer.dart';
import '../common/app_colors.dart';
import '../common/app_globals.dart';
import '../common/app_text_styles.dart';
import '../controllers/task_controller.dart';
import 'shadow_container.dart';

class StatusCell extends StatefulWidget {
  List<TaskData>? taskDataList;
  int? index;

  StatusCell({
    Key? key,
    this.taskDataList,
    this.index,
  }) : super(key: key);

  @override
  State<StatusCell> createState() => _StatusCellState();
}

class _StatusCellState extends State<StatusCell> {
  var TAG = "StatusCell.dart";
  final taskController = Get.find<TaskController>();
  RefreshController listViewRefreshController =
      RefreshController(initialRefresh: false);

  void onLoading() async {
    var funcTag = "onLoading";
    print("$TAG $funcTag running");
    setState(() {});
    if (taskController.taskDataCurrentPage < taskController.taskDataLastPage) {
      taskController.getTasksByPagination(
          page: taskController.taskDataCurrentPage + 1,
          lastPage: taskController.taskDataLastPage);
    }
    if (mounted) setState(() {});
    listViewRefreshController.loadComplete();
  }

  Future<void> refreshScreenData() async {
    listViewRefreshController.refreshCompleted();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DragTarget<TaskData>(
          onWillAccept: (data) => true,
          onAccept: (data) {
            if (data.status !=
                AppGlobals.instance.statusList[widget.index ?? 0]) {
              CustomFunctions.instance.hapticFeedback();
              final index = taskController.taskDataList
                  .indexWhere((t) => t.id == data?.id);
              if (index >= 0)
                taskController.undoTaskData = TaskData.fromJson(
                    taskController.taskDataList[index]!.toJson());
              data.status = AppGlobals.instance.statusList[widget.index ?? 0];
              data.updatedAt = CustomFunctions.instance.timeStamp();
              taskController.updateTask(data!, name: "status updated");
            }
          },
          builder: (context, candidateData, rejectedData) {
            return dragTargetWidget();
          },
        ),
        SizedBox(
          width: 15,
        ),
      ],
    );
  }

  dragTargetWidget() {
    return ShadowContainer(
      height: 100.h,
      width: 80.w,
      bgColor: AppColors.instance.whiteColor,
      radius: 15,
      child: Column(
        children: [
          ShadowContainer(
            height: 55,
            width: 80.w,
            bgColor: AppColors.instance.secondaryColor,
            // bgColor: AppGlobals.instance.statusColorsList[widget.index ?? 0],
            topRightRadius: 15,
            topLeftRadius: 15,
            child: Container(
              padding: AppGlobals.instance.screensPadding,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ShadowContainer(
                    height: 10,
                    width: 10,
                    bgColor: AppColors.instance.whiteColor,
                    radius: 100,
                    child: Container(),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Text(
                      AppGlobals.instance.statusList[widget.index ?? 0],
                      style: AppTextStyles.instance.w700S20(
                        color: AppColors.instance.whiteColor,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "${widget.taskDataList?.length ?? 0}",
                    style: AppTextStyles.instance.w700S20(
                      color: AppColors.instance.whiteColor,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SmartRefresher(
              enablePullDown: false,
              header: WaterDropMaterialHeader(
                backgroundColor: AppColors.instance.scaffoldColor,
                color: AppColors.instance.primaryColor,
              ),
              onRefresh: refreshScreenData,
              enablePullUp: true,
              controller: listViewRefreshController,
              onLoading: onLoading,
              footer: CustomFunctions.instance.hideSmartRefresherFooterLoader(),
              child: (widget.taskDataList ?? []).isNotEmpty
                  ? ListView.builder(
                      itemCount: widget.taskDataList?.length,
                      physics: BouncingScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(0, 15, 0, 80),
                      itemBuilder: (context, index) {
                        return TaskCell(
                          taskData: widget.taskDataList?[index],
                          index: widget.index,
                        );
                      },
                    )
                  : Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "No task",
                            style: AppTextStyles.instance.w500S15(
                              color: AppColors.instance.blackColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
