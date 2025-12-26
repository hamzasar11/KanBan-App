import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:kan_ban/common/app_colors.dart';
import '../database_services/database_service.dart';

class AppGlobals {
  //
  static AppGlobals instance = AppGlobals.init();

  AppGlobals.init();

  AppGlobals? appGlobals;

  //
  String appName = "KanBan";
  int device =
      kIsWeb ? 2 : (Platform.isIOS ? 0 : 1); // iOS: 0, android: 1, web: 2
  double topSafeAreaHeight = 0.0;
  double bottomSafeAreaHeight = 0.0;
  Orientation? orientation;
  double screenHeight = 0.0;
  double screenWidth = 0.0;
  var screensPadding = EdgeInsets.fromLTRB(20, 0, 20, 0);
  var statusList = ["To Do", "In Progress", "Review", "Done"];
  var statusColorsList = [
    AppColors.instance.toDoColor,
    AppColors.instance.inProgressColor,
    AppColors.instance.reviewColor,
    AppColors.instance.doneColor
  ];

  //
  var db = DatabaseService.instance;

  //
  RouteObserver<ModalRoute<void>> routeObserver =
      RouteObserver<ModalRoute<void>>();
}
