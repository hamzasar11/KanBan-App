import 'package:flutter/material.dart';
import 'package:kan_ban/widgets/shadow_container.dart';
import '../common/app_colors.dart';
import '../common/app_text_styles.dart';
import '../common/custom_functions.dart';

class CustomTag extends StatefulWidget {
  String? title;
  Function? onPressedCross;
  EdgeInsets? margin;
  Color? bgColor;
  Color? textColor;

  CustomTag({
    Key? key,
    this.title,
    this.onPressedCross,
    this.margin,
    this.bgColor,
    this.textColor,
  }) : super(key: key);

  @override
  State<CustomTag> createState() => _CustomTagState();
}

class _CustomTagState extends State<CustomTag> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.margin ?? EdgeInsets.fromLTRB(5, 5, 5, 5),
      child: ShadowContainer(
        radius: 100,
        bgColor: widget.bgColor ?? AppColors.instance.primaryColor,
        child: Container(
          padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                widget.title ?? "",
                style: AppTextStyles.instance.w500S15(
                  color: widget.textColor ?? AppColors.instance.whiteColor,
                ),
                textAlign: TextAlign.center,
              ),
              Visibility(
                visible: widget.onPressedCross != null,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    ShadowContainer(
                      height: 20,
                      width: 20,
                      radius: 100,
                      bgColor: AppColors.instance.whiteColor,
                      child: Icon(
                        Icons.close,
                        size: 15,
                        color: AppColors.instance.blackColor,
                      ),
                      onTap: () {
                        CustomFunctions.instance.hapticFeedback();
                        if (widget.onPressedCross != null) {
                          widget.onPressedCross!();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
