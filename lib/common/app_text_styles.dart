import 'package:flutter/cupertino.dart';
import 'app_colors.dart';

class AppTextStyles {
  //
  static AppTextStyles instance = AppTextStyles.init();

  AppTextStyles.init();

  AppTextStyles? appTextStyles;

  //
  w400S11({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w400,
      fontSize: 12.0,
    );
  }

  w400S12({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w400,
      fontSize: 12.0,
    );
  }

  w400S13({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w400,
      fontSize: 13.0,
    );
  }

  w500S9({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 9.0,
    );
  }

  w500S10({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 10.0,
    );
  }

  w500S12({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 12.0,
    );
  }

  w500S13({Color? color, TextDecoration? decoration}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 13.0,
      decoration: decoration,
    );
  }

  w500S14({Color? color, TextDecoration? decoration}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 14.0,
      decoration: decoration,
    );
  }

  w500S15({Color? color, bool? underline}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 15.0,
      decoration: (underline ?? false) ? TextDecoration.underline : null,
    );
  }

  w500S16({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 16.0,
    );
  }

  w500S17({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 17.0,
    );
  }

  w500S18({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 18.0,
    );
  }

  w500S20({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w500,
      fontSize: 20.0,
    );
  }

  w600S9({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 9.0,
    );
  }

  w600S10({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 10.0,
    );
  }

  w600S11({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 11.0,
    );
  }

  w600S12({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 12.0,
    );
  }

  w600S13({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 13.0,
    );
  }

  w600S13Height1Point4({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 13.0,
      height: 1.4,
    );
  }

  w600S14({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 14.0,
    );
  }

  w600S15({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 15.0,
    );
  }

  w600S16({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 16.0,
    );
  }

  w600S17({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 17.0,
    );
  }

  w600S18({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 18.0,
    );
  }

  w600S20({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 20.0,
    );
  }

  w600S22({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 22.0,
    );
  }

  w600S23({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 23.0,
    );
  }

  w600S24({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 24.0,
    );
  }

  w600S25({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 25.0,
    );
  }

  w600S32({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 32.0,
    );
  }

  w600S35({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w600,
      fontSize: 35.0,
    );
  }

  w700S8({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 8.0,
    );
  }

  w700S9({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 9.0,
    );
  }

  w700S10({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 10.0,
    );
  }

  w700S12({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 12.0,
    );
  }

  w700S15({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 15.0,
    );
  }

  w700S16({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 16.0,
    );
  }

  w700S18({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 18.0,
    );
  }

  w700S20({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 20.0,
    );
  }

  w700S22({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 22.0,
    );
  }

  w700S23({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 23.0,
    );
  }

  w700S24({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 24.0,
    );
  }

  w700S25({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 25.0,
    );
  }

  w700S30({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 30.0,
    );
  }

  w700S30Height1Point2({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 30.0,
      height: 1.2,
    );
  }

  w700S35({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w700,
      fontSize: 35.0,
    );
  }

  w900S33({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w900,
      fontSize: 33.0,
    );
  }

  w900S50({Color? color}) {
    return TextStyle(
      color: color ?? AppColors.instance.primaryColor,
      fontWeight: FontWeight.w900,
      fontSize: 50.0,
    );
  }
}
