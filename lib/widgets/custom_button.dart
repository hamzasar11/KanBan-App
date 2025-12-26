import 'package:flutter/material.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';
import '../common/app_text_styles.dart';

class CustomButton extends StatefulWidget {
  String buttonText;
  VoidCallback onPressed;
  double buttonHeight;
  double? buttonWidth;
  double buttonRadius;
  Color buttonColor;
  Color textColor;
  bool isEnable;
  TextStyle? textStyle;

  CustomButton({
    Key? key,
    required this.buttonText,
    required this.onPressed,
    required this.buttonHeight,
    this.buttonWidth,
    required this.buttonRadius,
    required this.buttonColor,
    required this.textColor,
    required this.isEnable,
    this.textStyle,
  }) : super(key: key);

  @override
  State<CustomButton> createState() => _GeneralButtonState();
}

class _GeneralButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.buttonHeight,
      width: widget.buttonWidth ?? double.infinity,
      color: Colors.transparent,
      child: Stack(
        children: <Widget>[
          ZoomTapAnimation(
            child: Container(
              height: widget.buttonHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(widget.buttonRadius),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.buttonRadius),
                child: GestureDetector(
                  onTap: widget.onPressed,
                  child: Container(
                    height: widget.buttonHeight,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: widget.isEnable
                            ? [widget.buttonColor, widget.buttonColor]
                            : [
                                widget.buttonColor.withOpacity(0.5),
                                widget.buttonColor.withOpacity(0.5)
                              ],
                        // Add your gradient colors
                        begin: Alignment.centerLeft,
                        // Start from the left
                        end: Alignment.centerRight, // End at the right
                      ),
                      borderRadius: BorderRadius.circular(widget.buttonRadius),
                    ),
                    padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                    child: Center(
                      child: Text(
                        widget.buttonText,
                        style: (widget.textStyle != null)
                            ? widget.textStyle
                            : AppTextStyles.instance.w700S18(
                                color: widget.textColor,
                              ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            height: widget.isEnable ? 0 : double.infinity,
            width: widget.isEnable ? 0 : double.infinity,
            color: Colors.transparent,
          ),
        ],
      ),
    );
  }
}
