import 'package:flutter/cupertino.dart';

class CustomValidator {
  //
  static CustomValidator instance = CustomValidator.init();

  CustomValidator.init();

  static CustomValidator? customValidator;

  //
  String? email(BuildContext context, String? value) {
    if (value!.isEmpty) {
      return "Email is required";
    } else if (!RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(value)) {
      return "Please enter valid email";
    }
    return null;
  }

  String? password(BuildContext context, String? value) {
    if (value!.isEmpty) {
      return "Password is required";
    } else if (value.length < 8) {
      return "Password should be greater than 8 digits";
    }
    return null;
  }

  String? loginPassword(BuildContext context, String? value) {
    if (value!.isEmpty) {
      return "Password is required";
    }
    return null;
  }

  String? confirmPassword(
      BuildContext context, String? value, String oldPassword) {
    if (value!.isEmpty) {
      return "Confirm Password is required";
    } else if (value.length < 8) {
      return "Password should be greater than 8 digits";
    } else if (value != oldPassword) {
      return "Confirm Password is not matched";
    }
    return null;
  }

  String? isEmpty(BuildContext context, String? value) {
    if (value!.isEmpty) {
      return "Confirm Password is required";
    }
    return null;
  }

  String? isEmptyTitle(BuildContext context, String? value) {
    if (value!.isEmpty) {
      return "Title is required";
    }
    return null;
  }

  String? isEmptyFullName(BuildContext context, String? value) {
    if (value!.isEmpty) {
      return "Name is required";
    }
    return null;
  }

  String? number(BuildContext context, String? value) {
    if (value!.isEmpty) {
      return "Phone Number is required";
    } else if (value.length < 6) {
      return "Phone number should be at least 6 digits";
    }
    return null;
  }

  String? isNotEmpty(BuildContext context, String? value) {
    if (value!.isEmpty) {
      return "Field cannot not be empty";
    }
    return null;
  }

  String? returnNull(String? value) => null;
}
