import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../common/app_colors.dart';
import '../../common/app_globals.dart';
import '../../common/app_text_styles.dart';
import '../board/board_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var TAG = "SplashScreen.dart";

  goTo() {
    Future.microtask(() async {
      await Future.delayed(Duration(milliseconds: 2000));
      Get.offAll(
        () => BoardScreen(),
      );
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    goTo();
  }

  @override
  Widget build(BuildContext context) {
    AppGlobals.instance.topSafeAreaHeight = MediaQuery.of(context).padding.top;
    AppGlobals.instance.bottomSafeAreaHeight =
        MediaQuery.of(context).padding.bottom;
    AppGlobals.instance.orientation = MediaQuery.of(context).orientation;
    AppGlobals.instance.screenHeight = MediaQuery.of(context).size.height;
    AppGlobals.instance.screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.instance.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Transform.translate(
          offset:
              Offset(0, -((AppGlobals.instance.screenHeight / 100) * 10)),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: <Widget>[
              Center(
                child: Text(
                  AppGlobals.instance.appName,
                  style: AppTextStyles.instance.w900S33(),
                  textAlign: TextAlign.center,
                ),
              ),
              Container(
                height: 55,
                width: 55,
                child: SpinKitFadingCircle(
                  color: AppColors.instance.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
