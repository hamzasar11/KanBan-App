import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:kan_ban/common/app_text_styles.dart';
import '../common/app_colors.dart';
import '../common/custom_validators.dart';

class CountryCodePicker extends StatefulWidget {
  TextEditingController? initialCountryController;
  TextEditingController? countryCodeController;
  TextEditingController? phoneNumberController;
  FocusNode? focusNode;
  Function? onFieldSubmitted;
  bool? enable;

  CountryCodePicker({
    super.key,
    this.initialCountryController,
    this.countryCodeController,
    this.phoneNumberController,
    this.focusNode,
    this.onFieldSubmitted,
    this.enable,
  });

  @override
  State<CountryCodePicker> createState() => _CountryCodePickerState();
}

class _CountryCodePickerState extends State<CountryCodePicker> {
  var TAG = "CountryCodePicker.dart";
  String initialCountry = 'US';
  String countryCode = '+1';
  PhoneNumber number = PhoneNumber(isoCode: 'US');

  setTheInitialPhoneNo() {
    var funcTag = "setTheInitialPhoneNo";
    Future.microtask(() {
      setState(() {
        if (widget.initialCountryController?.text != "" &&
            widget.countryCodeController?.text != "") {
          initialCountry = widget.initialCountryController?.text ?? 'US';
          countryCode = widget.countryCodeController?.text ?? '+1';
          number = PhoneNumber(isoCode: initialCountry);
        }
      });
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setTheInitialPhoneNo();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: AppColors.instance.textFieldColor,
              focusedBorder: OutlineInputBorder(
                gapPadding: 20,
                borderSide: BorderSide(
                  color: Colors.black,
                ),
                borderRadius: BorderRadius.circular(100.0),
              ),
              // errorBorder: OutlineInputBorder(
              //   borderRadius: BorderRadius.circular(100),
              //   borderSide: BorderSide(color: Colors.red),
              // ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: BorderSide(color: Colors.black),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: BorderSide(color: Colors.black),
              ),
            ),
          ),
          child: InternationalPhoneNumberInput(
            focusNode: widget.focusNode,
            onFieldSubmitted: (value) {
              if (widget.onFieldSubmitted != null) {
                widget.onFieldSubmitted!();
              }
            },
            onInputChanged: (PhoneNumber number) {
              if (widget.phoneNumberController != null) {
                if (widget.phoneNumberController!.text.isNotEmpty &&
                    widget.phoneNumberController!.text.startsWith('0')) {
                  widget.phoneNumberController!.clear();
                  setState(() {});
                  return;
                }
              }
              setState(() {
                initialCountry = number.isoCode.toString();
              });
              if (widget.initialCountryController != null) {
                widget.initialCountryController?.text = "${initialCountry}";
              }
              setState(() {
                countryCode = number.dialCode.toString();
              });
              if (widget.countryCodeController != null) {
                widget.countryCodeController?.text = "${countryCode}";
              }
            },
            onInputValidated: (bool value) {},
            selectorConfig: SelectorConfig(
              trailingSpace: false,
              leadingPadding: 10,
              showFlags: false,
              selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
              setSelectorButtonAsPrefixIcon: true,
              useBottomSheetSafeArea: true,
            ),
            ignoreBlank: true,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            selectorTextStyle: AppTextStyles.instance.w500S15(
              color: AppColors.instance.blackColor,
            ),
            initialValue: number,
            inputDecoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
                borderRadius: BorderRadius.circular(100.0),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: BorderSide(color: Colors.transparent),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: BorderSide(color: Colors.transparent),
              ),
              hintText: "Mobile number",
              hintStyle: AppTextStyles.instance.w500S15(
                color: AppColors.instance.fieldHintColor,
              ),
            ),
            textStyle: AppTextStyles.instance.w500S15(
              color: AppColors.instance.blackColor,
            ),
            cursorColor: AppColors.instance.cursorColor,
            spaceBetweenSelectorAndTextField: 0,
            validator: (String? value) =>
                CustomValidator.instance.number(context, value),
            textFieldController: widget.phoneNumberController,
            formatInput: true,
            keyboardType:
                TextInputType.numberWithOptions(signed: false, decimal: false),
            inputBorder: InputBorder.none,
            onSaved: (PhoneNumber number) {
              print('On Saved: $number');
            },
            locale: "en",
            searchBoxDecoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
                borderRadius: BorderRadius.circular(100.0),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: BorderSide(color: Colors.transparent),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                borderSide: BorderSide(color: Colors.transparent),
              ),
              hintText: "Search by country name or dial code",
              hintStyle: AppTextStyles.instance.w500S15(
                color: AppColors.instance.fieldHintColor,
              ),
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: double.infinity,
              height: 55,
              color: (widget.enable ?? true) ? null : Colors.transparent,
            ),
          ],
        ),
      ],
    );
  }
}
