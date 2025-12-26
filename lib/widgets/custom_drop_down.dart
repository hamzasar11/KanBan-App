import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:kan_ban/common/app_globals.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import '../common/app_colors.dart';
import '../common/app_text_styles.dart';

class CustomDropDown extends StatefulWidget {
  String? hintText;
  bool? alignCenter;
  List<String>? itemsList;
  String? selectedItem;
  Function(String?)? onChanged;
  double? radius;

  CustomDropDown({
    super.key,
    this.hintText,
    this.alignCenter,
    this.itemsList,
    this.selectedItem,
    this.onChanged,
    this.radius,
  });

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      padding: AppGlobals.instance.screensPadding,
      decoration: BoxDecoration(
        color: AppColors.instance.textFieldColor,
        borderRadius: BorderRadius.circular(widget.radius ?? 100.0),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.radius ?? 100.0),
        child: DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            barrierColor: Colors.transparent,
            hint: Transform.translate(
              offset: Offset((widget.alignCenter ?? false) ? 10 : 0, 0),
              child: Text(
                widget.hintText ?? "",
                style: AppTextStyles.instance.w500S15(
                  color: AppColors.instance.fieldHintColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            iconStyleData: IconStyleData(
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.instance.fieldHintColor,
              ),
            ),
            alignment: (widget.alignCenter ?? false)
                ? Alignment.center
                : Alignment.centerLeft,
            isExpanded: true,
            buttonStyleData: ButtonStyleData(
              padding: EdgeInsets.symmetric(horizontal: 1),
              height: 65,
              width: AppGlobals.instance.screenWidth - 52,
            ),
            dropdownStyleData: DropdownStyleData(
              // maxHeight: (screenHeight / 100.0) * 50.0,
              maxHeight: 230.0,
              width: AppGlobals.instance.screenWidth - 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
              ),
              offset: const Offset(-15, 0),
              scrollbarTheme: ScrollbarThemeData(
                radius: const Radius.circular(15),
                thickness: MaterialStateProperty.all(6),
                thumbVisibility: MaterialStateProperty.all(true),
              ),
            ),
            menuItemStyleData: MenuItemStyleData(
              height: 35,
              // height: 55,
            ),
            onMenuStateChange: (isOpen) {
              if (!isOpen) {}
            },
            value: widget.selectedItem,
            items: (widget.itemsList ?? []).map((String value) {
              return DropdownMenuItem<String>(
                onTap: () {
                  setState(() {
                    widget.selectedItem = value!;
                  });
                },
                value: value,
                child: Container(
                  color: Colors.transparent,
                  height: 55,
                  // padding: AppGlobals.instance.screensPadding,
                  child: Row(
                    mainAxisAlignment: (widget.alignCenter ?? false)
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
                    children: <Widget>[
                      SizedBox(
                        width: 0,
                      ),
                      Flexible(
                        child: Container(
                          // width: getWidth - 80,
                          child: Align(
                            alignment: (widget.alignCenter ?? false)
                                ? Alignment.center
                                : Alignment.centerLeft,
                            child: Text(
                              "${value}",
                              style: AppTextStyles.instance.w600S15(
                                color: AppColors.instance.blackColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                widget.selectedItem = newValue!;
                if (widget.onChanged != null) {
                  widget.onChanged!(newValue);
                }
              });
            },
          ),
        ),
      ),
    );
  }
}
