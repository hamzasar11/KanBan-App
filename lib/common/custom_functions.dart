import 'dart:math';
import 'package:faker/faker.dart' hide Image;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:kan_ban/common/app_globals.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../controllers/general_controller.dart';
import '../models/task.dart';
import 'app_colors.dart';

class CustomFunctions {
  //
  static CustomFunctions instance = CustomFunctions.init();

  CustomFunctions.init();

  static CustomFunctions? customFunctions;

  //
  final generalController = Get.find<GeneralController>();

  //
  hapticFeedback({int? strength}) async {
    if (strength == 1) {
      HapticFeedback.lightImpact();
    } else if (strength == 2) {
      HapticFeedback.mediumImpact();
    } else if (strength == 3) {
      HapticFeedback.heavyImpact();
    } else if (strength == 4) {
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.lightImpact();
    }
  }

  timeStamp() {
    return convertLocalToInternationalTimeStamp(
        DateTime.now().toIso8601String().toString());
  }

  convertLocalToInternationalTimeStamp(String localTimeStamp) {
    var funcTag = "convertLocalToInternationalTimeStamp";
    try {
      // Parse the ISO string to a DateTime object
      DateTime localTime = DateTime.parse(localTimeStamp);

      // Convert the parsed DateTime to UTC
      DateTime utcTime = localTime.toUtc();

      // Return the UTC time as an ISO 8601 string
      return utcTime.toIso8601String();
    } catch (e) {
      print("$funcTag error: $e");
      return localTimeStamp;
    }
  }

  convertInternationalToLocalTimeStamp(String utcTimeStamp) {
    var funcTag = "convertInternationalToLocalTimeStamp";
    try {
      // Parse the ISO string to a DateTime object (which is in UTC)
      DateTime utcTime = DateTime.parse(utcTimeStamp);

      // Convert the UTC DateTime object to local time
      DateTime localTime = utcTime.toLocal();

      // Return the local time as an ISO 8601 string
      return localTime.toIso8601String();
    } catch (e) {
      print("$funcTag error: $e");
      return utcTimeStamp;
    }
  }

  unFocusField() async {
    var funcTag = "unFocusField";
    try {
      FocusManager.instance.primaryFocus?.unfocus();
    } catch (e) {
      print('$funcTag unFocusField Error: $e');
    }
  }

  autoCapitalFirstLetter() {
    return TextInputFormatter.withFunction(
      (oldValue, newValue) {
        if (newValue.text.isNotEmpty) {
          String capitalizedText =
              newValue.text[0].toUpperCase() + newValue.text.substring(1);
          return newValue.copyWith(text: capitalizedText);
        }
        return newValue;
      },
    );
  }

  showGetSnackBar(String preImagePath, String setTitle, String setMessage,
      String postImagePath,
      {int? displayDuration}) {
    Future.microtask(() {
      hapticFeedback();
      Get.rawSnackbar(
        message: " ",
        titleText: Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                setTitle.toLowerCase() == "success".toLowerCase()
                    ? "assets/icons/check.png"
                    : preImagePath,
                height: 20,
                width: 20,
                color: AppColors.instance.whiteColor,
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        setTitle,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        setMessage,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              GestureDetector(
                onTap: () {
                  hapticFeedback();
                  Get.back();
                },
                child: Image.asset(
                  postImagePath,
                  height: 20,
                  width: 20,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        margin: EdgeInsets.fromLTRB(28, 20, 28, 40),
        padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
        borderRadius: 10,
        backgroundColor: AppColors.instance.primaryColor,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: displayDuration ?? 1),
      );
    });
  }

  String getCurrentDayName() {
    var funcTag = "getCurrentDayName";
    final now = DateTime.now();
    print("$funcTag now: ${now}");

    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    return days[now.weekday - 1];
  }

  String getCurrentDate() {
    var funcTag = "getCurrentFormattedDate";
    final now = DateTime.now();
    final formatter = DateFormat('dd MMMM yyyy'); // e.g., 25 January 2027
    return formatter.format(now);
  }

  hideSmartRefresherFooterLoader() {
    return ClassicFooter(
      height: 0.001,
      loadStyle: LoadStyle.HideAlways,
      textStyle: TextStyle(color: Colors.transparent),
      loadingIcon: Container(),
      canLoadingIcon: Container(),
      idleIcon: Container(),
      noMoreIcon: Container(),
      failedIcon: Container(),
    );
  }

  getDoneDateTime({String? date}) {
    var funcTag = "getDoneDateTime";
    print("$funcTag date: ${date}");
    try {
      DateTime dateTime = DateTime.parse(date ?? timeStamp()).toLocal();
      return DateFormat("dd MMM, yyyy 'at' hh:mm a").format(dateTime);
    } catch (e) {
      return "";
    }
  }

  generateRandomPhoneNumber({int min = 1000000000, int max = 4294967295}) {
    final random = Random();
    return "${min + random.nextInt(max - min)}";
  }

  TaskData generateDummyTask() {
    final faker = Faker();
    return TaskData(
      title: faker.lorem.sentence(),
      notes: faker.lorem.sentences(3).join(" "),
      status: faker.randomGenerator.element(AppGlobals.instance.statusList),
      tags: List.generate(
        faker.randomGenerator.integer(3, min: 1),
        (_) => faker.lorem.word(),
      ),
      name: faker.person.name(),
      isoCountryNameCode: "US",
      isoCode: "+1",
      phoneNumber: generateRandomPhoneNumber(),
      email: faker.internet.email(),
      address: faker.address.streetAddress(),
      company: faker.company.name(),
      createdAt:
          faker.date.dateTime(minYear: 2020, maxYear: 2025).toIso8601String(),
    );
  }

  generateDummyTasks() async {
    var funcTag = "generateDummyTasks";
    int count = 90;
    generalController.showLoading();
    var taskDataList = List.generate(count, (index) => generateDummyTask());
    for (var taskData in taskDataList) {
      // printTaskData(taskData);
      await AppGlobals.instance.db.insertTask(taskData);
    }
    generalController.hideLoading();
    return taskDataList;
  }

  printTaskData(TaskData taskData) {
    var funcTag = "printTaskData";
    print("$funcTag taskData.id: ${taskData.id}");
    print("$funcTag taskData.title: ${taskData.title}");
    print("$funcTag taskData.notes: ${taskData.notes}");
    print("$funcTag taskData.status: ${taskData.status}");
    print("$funcTag taskData.tags: ${taskData.tags}");
    print("$funcTag taskData.name: ${taskData.name}");
    print(
        "$funcTag taskData.isoCountryNameCode: ${taskData.isoCountryNameCode}");
    print("$funcTag taskData.isoCode: ${taskData.isoCode}");
    print("$funcTag taskData.phoneNumber: ${taskData.phoneNumber}");
    print("$funcTag taskData.email: ${taskData.email}");
    print("$funcTag taskData.address: ${taskData.address}");
    print("$funcTag taskData.company: ${taskData.company}");
    print("$funcTag taskData.createdAt: ${taskData.createdAt}");
    print("$funcTag taskData.updatedAt: ${taskData.updatedAt}");
  }
}
