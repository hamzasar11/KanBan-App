import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kan_ban/common/custom_functions.dart';
import 'package:kan_ban/models/task.dart';
import 'package:sizer/sizer.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';
import '../common/app_colors.dart';
import '../common/app_globals.dart';
import '../common/app_text_styles.dart';
import '../common/custom_dialog_box.dart';
import '../controllers/task_controller.dart';
import '../views/add/new_task.dart';
import 'shadow_container.dart';

class TaskCell extends StatefulWidget {
  TaskData? taskData;
  int? index;

  TaskCell({
    Key? key,
    this.taskData,
    this.index,
  }) : super(key: key);

  @override
  State<TaskCell> createState() => _TaskCellState();
}

class _TaskCellState extends State<TaskCell> {
  final taskController = Get.find<TaskController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LongPressDraggable<TaskData>(
          data: widget.taskData,
          feedback: Material(
            color: Colors.transparent,
            child: draggableWidget(),
          ),
          childWhenDragging: Opacity(
            opacity: 0.5,
            child: draggableWidget(),
          ),
          child: draggableWidget(),
        ),
        SizedBox(
          height: 15,
        ),
      ],
    );
  }

  draggableWidget() {
    return ShadowContainer(
      width: 72.w,
      bgColor: AppColors.instance.whiteColor,
      radius: 15,
      child: Container(
        padding: EdgeInsets.fromLTRB(10, 15, 10, 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Container(
                      padding: EdgeInsets.fromLTRB(2, 0, 2, 0),
                      child: ShadowContainer(
                        height: 10,
                        width: 15.w,
                        bgColor: AppGlobals
                            .instance.statusColorsList[widget.index ?? 0],
                        radius: 2,
                        boxShadow: [],
                        child: Container(),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                iconButton(
                  icon: Icon(
                    Icons.remove_circle_rounded,
                    size: 20,
                    color: AppColors.instance.blackColor,
                  ),
                  onTap: () async {
                    await CustomDialogBox.showConfirmationDialog(
                      context: context,
                      title: "Are you sure?",
                      description: "Are you sure you want to delete the task?",
                      btnYesTitle: "Yes, Delete",
                      btnYesPressed: () async {
                        Get.back();
                        taskController.deleteTask(widget.taskData!);
                      },
                    );
                  },
                ),
                SizedBox(
                  width: 5,
                ),
                iconButton(
                  icon: Icon(
                    Icons.edit_note_rounded,
                    size: 25,
                    color: AppColors.instance.blackColor,
                  ),
                  onTap: () {
                    Get.to(
                      () => NewTask(
                        taskData: widget.taskData,
                      ),
                    );
                  },
                ),
              ],
            ),
            Text(
              widget.taskData?.title ?? "",
              style: AppTextStyles.instance.w700S18(
                color: AppColors.instance.blackColor,
              ),
              textAlign: TextAlign.start,
            ),
            SizedBox(
              height: 1,
            ),
            Text(
              widget.taskData?.notes ?? "",
              style: AppTextStyles.instance.w400S13(
                color: AppColors.instance.blackColor,
              ),
              textAlign: TextAlign.start,
            ),
            Visibility(
              visible: widget.index == 3,
              child: Container(
                padding: EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: ShadowContainer(
                  bgColor: AppColors.instance.whiteColor,
                  radius: 100,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.access_time_filled_rounded,
                          size: 15,
                          color: AppColors.instance.blackColor,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Flexible(
                          child: Text(
                            CustomFunctions.instance.getDoneDateTime(
                                    date: widget.taskData?.updatedAt ??
                                        widget.taskData?.createdAt) ??
                                "",
                            style: AppTextStyles.instance.w400S12(
                              color: AppColors.instance.blackColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  iconButton({
    Icon? icon,
    Function? onTap,
  }) {
    return ZoomTapAnimation(
      onTap: () async {
        if (onTap != null) {
          CustomFunctions.instance.hapticFeedback();
          onTap!();
        }
      },
      child: Container(
        height: 30,
        width: 30,
        color: Colors.transparent,
        child: Align(
          alignment: Alignment.center,
          child: icon,
        ),
      ),
    );
  }
}
