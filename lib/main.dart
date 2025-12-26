import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kan_ban/views/intro/splash_screen.dart';
import 'package:sizer/sizer.dart';
import 'common/app_colors.dart';
import 'common/app_globals.dart';
import 'controllers/general_controller.dart';
import 'controllers/task_controller.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    return Sizer(builder: (context, orientation, deviceType) {
      return Container(
        child: GetMaterialApp(
          navigatorObservers: [AppGlobals.instance.routeObserver],
          initialBinding: InitialBinding(),
          builder: (context, child) {
            return ScrollConfiguration(
              behavior: MyBehavior(),
              child: child!,
            );
          },
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            primarySwatch: Colors.orange,
            scaffoldBackgroundColor: AppColors.instance.scaffoldColor,
          ),
          darkTheme: ThemeData.dark(
            useMaterial3: true,
          ),
          title: AppGlobals.instance.appName,
          home: SplashScreen(),
        ),
      );
    });
  }
}

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(GeneralController());
    Get.put(TaskController());
    initializeDateFormatting();
  }
}