import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';
import 'app_colors.dart';
import '../widgets/custom_button.dart';

class CustomDialogBox {
  // show loading
  static void showLoading({String? message, bool? fadeShimmer}) {
    if (fadeShimmer ?? false) return;
    Get.dialog(
      barrierDismissible: false,
      barrierColor: (fadeShimmer ?? false) ? Colors.transparent : null,
      Dialog(
        elevation: 0,
        insetPadding: EdgeInsets.zero,
        backgroundColor: (fadeShimmer ?? false)
            ? Colors.transparent
            : Colors.black.withOpacity(0.001),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: (fadeShimmer ?? false)
                    ? Container(
                        color: Colors.transparent,
                      )
                    : SpinKitFoldingCube(
                        color: AppColors.instance.primaryColor,
                        size: 60,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // hide loading
  static void hideLoading() {
    if (Get.isDialogOpen!) Get.back();
  }

  // show success dialog
  static showSuccessDialog({
    String? title,
    String? description,
    VoidCallback? btnYesPressed,
  }) {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 6,
            sigmaY: 6,
          ),
          child: Center(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: AlertDialog(
                actionsPadding:
                    EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                backgroundColor: AppColors.instance.whiteColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                actions: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 1.h,
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ZoomTapAnimation(
                              onTap: () {
                                if (btnYesPressed != null) {
                                  btnYesPressed();
                                } else {
                                  Get.back();
                                }
                              },
                              child: Icon(
                                Icons.close,
                                color: AppColors.instance.blackColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 1.h,
                            ),
                            Icon(
                              Icons.check_circle_rounded,
                              color: AppColors.instance.blackColor,
                              size: 40,
                            ),
                            SizedBox(
                              height: 1.5.h,
                            ),
                            Text(
                              title ?? "",
                              style: TextStyle(
                                fontFamily: "bold",
                                fontSize: 25,
                                fontWeight: FontWeight.w800,
                                color: AppColors.instance.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            Text(
                              description ?? "",
                              style: TextStyle(
                                fontFamily: "regular",
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: AppColors.instance.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 3.5.h,
                            ),
                            Container(
                              child: SizedBox(
                                child: CustomButton(
                                  buttonText: "OK",
                                  onPressed: () {
                                    if (btnYesPressed != null) {
                                      btnYesPressed();
                                    } else {
                                      Get.back();
                                    }
                                  },
                                  buttonHeight: 50,
                                  buttonRadius: 100.0,
                                  buttonColor: AppColors.instance.primaryColor,
                                  textColor: AppColors.instance.whiteColor,
                                  textStyle: TextStyle(
                                    fontFamily: "semiBold",
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.instance.whiteColor,
                                  ),
                                  isEnable: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // show error dialog
  static showErrorDialog({
    String? title = 'Error',
    String? description = 'Something went wrong.',
    VoidCallback? btnYesPressed,
    BuildContext? context,
  }) {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 6,
            sigmaY: 6,
          ),
          child: Center(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: AlertDialog(
                actionsPadding:
                    EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                backgroundColor: AppColors.instance.whiteColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                actions: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 1.h,
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ZoomTapAnimation(
                              onTap: () {
                                if (btnYesPressed != null) {
                                  btnYesPressed();
                                } else {
                                  Get.back();
                                }
                              },
                              child: Icon(
                                Icons.close,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 1.h,
                            ),
                            Icon(
                              Icons.error_rounded,
                              color: AppColors.instance.blackColor,
                              size: 40,
                            ),
                            SizedBox(
                              height: 1.5.h,
                            ),
                            Text(
                              title ?? "",
                              style: TextStyle(
                                fontFamily: "bold",
                                fontSize: 25,
                                fontWeight: FontWeight.w800,
                                color: AppColors.instance.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            Text(
                              description ?? "",
                              style: TextStyle(
                                fontFamily: "regular",
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: AppColors.instance.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 3.5.h,
                            ),
                            Container(
                              child: SizedBox(
                                child: CustomButton(
                                  buttonText: "OK",
                                  onPressed: () {
                                    if (btnYesPressed != null) {
                                      btnYesPressed();
                                    } else {
                                      Get.back();
                                    }
                                  },
                                  buttonHeight: 50,
                                  buttonRadius: 100.0,
                                  buttonColor: AppColors.instance.primaryColor,
                                  textColor: AppColors.instance.whiteColor,
                                  textStyle: TextStyle(
                                    fontFamily: "semiBold",
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.instance.whiteColor,
                                  ),
                                  isEnable: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // show confirmation dialog
  static showConfirmationDialog({
    String? title,
    String? description,
    VoidCallback? btnCrossPressed,
    String? btnYesTitle,
    VoidCallback? btnYesPressed,
    BuildContext? context,
  }) async {
    await Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 6,
            sigmaY: 6,
          ),
          child: Center(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: AlertDialog(
                actionsPadding:
                    EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                actions: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 1.h,
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ZoomTapAnimation(
                              onTap: () {
                                if (btnCrossPressed != null) {
                                  btnCrossPressed();
                                } else {
                                  Get.back();
                                }
                              },
                              child: Icon(
                                Icons.close,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 1.h,
                            ),
                            Icon(
                              Icons.question_mark_rounded,
                              color: Colors.black,
                              size: 40,
                            ),
                            SizedBox(
                              height: 1.5.h,
                            ),
                            Text(
                              title ?? "",
                              style: TextStyle(
                                fontFamily: "bold",
                                fontSize: 25,
                                fontWeight: FontWeight.w800,
                                color: AppColors.instance.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            Text(
                              description ?? "",
                              style: TextStyle(
                                fontFamily: "regular",
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: AppColors.instance.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 3.5.h,
                            ),
                            Container(
                              child: SizedBox(
                                child: CustomButton(
                                  buttonText: btnYesTitle ?? "OK",
                                  onPressed: () {
                                    if (btnYesPressed != null) {
                                      btnYesPressed();
                                    } else {
                                      Get.back();
                                    }
                                  },
                                  buttonHeight: 50,
                                  buttonRadius: 100.0,
                                  buttonColor: AppColors.instance.primaryColor,
                                  textColor: AppColors.instance.whiteColor,
                                  textStyle: TextStyle(
                                    fontFamily: "semiBold",
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.instance.whiteColor,
                                  ),
                                  isEnable: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // internet connection dialog
  static showInternetConnectionDialog({
    String? title = 'Internet Connection',
    String? description =
        'Kindly ensure you have a stable internet connection.',
    VoidCallback? btnYesPressed,
    BuildContext? context,
  }) {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 6,
            sigmaY: 6,
          ),
          child: Center(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: AlertDialog(
                actionsPadding:
                    EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                actions: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 1.h,
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ZoomTapAnimation(
                              onTap: () {
                                if (btnYesPressed != null) {
                                  btnYesPressed();
                                } else {
                                  Get.back();
                                }
                              },
                              child: Icon(
                                Icons.close,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 1.h,
                            ),
                            Icon(
                              Icons.error_rounded,
                              color: Colors.black,
                              size: 40,
                            ),
                            SizedBox(
                              height: 1.5.h,
                            ),
                            Text(
                              title ?? "",
                              style: TextStyle(
                                fontFamily: "bold",
                                fontSize: 25,
                                fontWeight: FontWeight.w800,
                                color: AppColors.instance.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 2.h,
                            ),
                            Text(
                              description ?? "",
                              style: TextStyle(
                                fontFamily: "regular",
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: AppColors.instance.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(
                              height: 3.5.h,
                            ),
                            Container(
                              child: SizedBox(
                                child: CustomButton(
                                  buttonText: "OK",
                                  onPressed: () {
                                    if (btnYesPressed != null) {
                                      btnYesPressed();
                                    } else {
                                      Get.back();
                                    }
                                  },
                                  buttonHeight: 50,
                                  buttonRadius: 100.0,
                                  buttonColor: AppColors.instance.primaryColor,
                                  textColor: AppColors.instance.whiteColor,
                                  textStyle: TextStyle(
                                    fontFamily: "semiBold",
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.instance.whiteColor,
                                  ),
                                  isEnable: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 2.h,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // update app dialog
  static showUpdateAppDialog({
    String? title = '',
    String? description = '',
    String? buttonTitle = '',
    VoidCallback? btnYesPressed,
    bool? showCrossButton = true,
    BuildContext? context,
  }) async {
    await Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 6,
            sigmaY: 6,
          ),
          child: WillPopScope(
            onWillPop: () async {
              if (btnYesPressed != null) {
                btnYesPressed();
              } else {
                Get.back();
              }
              return false; // Prevent auto-closing (we handle manually)
            },
            child: Center(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: AlertDialog(
                  actionsPadding:
                      EdgeInsets.symmetric(horizontal: 5.0, vertical: 0),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  actions: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 1.h,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 5.0, vertical: 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Visibility(
                                visible: showCrossButton ?? true,
                                child: ZoomTapAnimation(
                                  onTap: () {
                                    if (btnYesPressed != null) {
                                      btnYesPressed();
                                    } else {
                                      Get.back();
                                    }
                                  },
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                height: 1.h,
                              ),
                              Icon(
                                Icons.error_rounded,
                                color: Colors.black,
                                size: 40,
                              ),
                              SizedBox(
                                height: 1.5.h,
                              ),
                              Text(
                                title ?? "",
                                style: TextStyle(
                                  fontFamily: "bold",
                                  fontSize: 25,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.instance.blackColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(
                                height: 2.h,
                              ),
                              Text(
                                description ?? "",
                                style: TextStyle(
                                  fontFamily: "regular",
                                  fontSize: 17,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.instance.blackColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(
                                height: 3.5.h,
                              ),
                              Container(
                                child: SizedBox(
                                  child: CustomButton(
                                    buttonText: buttonTitle ?? "OK",
                                    onPressed: () {
                                      if (btnYesPressed != null) {
                                        btnYesPressed();
                                      } else {
                                        Get.back();
                                      }
                                    },
                                    buttonHeight: 50,
                                    buttonRadius: 100.0,
                                    buttonColor:
                                        AppColors.instance.primaryColor,
                                    textColor: AppColors.instance.whiteColor,
                                    textStyle: TextStyle(
                                      fontFamily: "semiBold",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.instance.whiteColor,
                                    ),
                                    isEnable: true,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
