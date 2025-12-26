import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../common/custom_dialog_box.dart';
import '../common/custom_functions.dart';
import '../api_services/api_exception_functions.dart';

class GeneralController extends GetxController {
  var TAG = "GeneralController.dart";
  RxInt currentIndex = 0.obs;

  int get getCurrentIndex => currentIndex.value;

  void onBottomBarTapped(int index) {
    CustomFunctions.instance.hapticFeedback();
    currentIndex.value = index;
  }

  showLoading({String? message, bool? fadeShimmer}) async {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
      await Future.delayed(Duration(milliseconds: 1000));
    }
    CustomDialogBox.showLoading(message: message, fadeShimmer: fadeShimmer);
  }

  hideLoading() {
    CustomDialogBox.hideLoading();
  }

  void handleError(error, BuildContext context, {String? title}) {
    hideLoading();
    if (error is BadRequestException) {
      var message = error.message;
      CustomDialogBox.showErrorDialog(
        description: message,
        context: context,
      );
    } else if (error is FetchDataException) {
      var message = error.message;
      CustomDialogBox.showErrorDialog(description: message, context: context);
    } else if (error.runtimeType.toString().toLowerCase() ==
        "FetchDataException".toLowerCase()) {
      var message = error.message;
      CustomDialogBox.showErrorDialog(description: message, context: context);
    } else if (error is ApiNotRespondingException) {
      CustomDialogBox.showErrorDialog(
          description: 'Oops! It took longer to respond.', context: context);
    } else {
      print("error.runtimeType: ${error.runtimeType}");
      print("title: ${title}");
      CustomDialogBox.showErrorDialog(
          description: '${error}', context: context, title: title ?? null);
    }
  }
}
