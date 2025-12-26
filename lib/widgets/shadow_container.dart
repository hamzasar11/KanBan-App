import 'dart:ui';
import 'package:flutter/material.dart';

class ShadowContainer extends StatefulWidget {
  double? height;
  double? width;
  double? radius;
  double? topLeftRadius;
  double? topRightRadius;
  double? bottomLeftRadius;
  double? bottomRightRadius;
  Color bgColor;
  List<BoxShadow>? boxShadow;
  Widget child;
  VoidCallback? onTap;

  ShadowContainer({
    Key? key,
    this.height,
    this.width,
    this.radius,
    this.topLeftRadius,
    this.topRightRadius,
    this.bottomLeftRadius,
    this.bottomRightRadius,
    required this.bgColor,
    this.boxShadow,
    required this.child,
    this.onTap,
  }) : super(key: key);

  @override
  State<ShadowContainer> createState() => _ShadowContainerState();
}

class _ShadowContainerState extends State<ShadowContainer> {
  @override
  Widget build(BuildContext context) {
    BorderRadius getBorderRadius() {
      return BorderRadius.only(
        topLeft: Radius.circular(widget.topLeftRadius ?? widget.radius ?? 0),
        topRight: Radius.circular(widget.topRightRadius ?? widget.radius ?? 0),
        bottomLeft:
            Radius.circular(widget.bottomLeftRadius ?? widget.radius ?? 0),
        bottomRight:
            Radius.circular(widget.bottomRightRadius ?? widget.radius ?? 0),
      );
    }

    Widget getShadowContainer() {
      return Container(
        height: widget.height,
        width: widget.width,
        decoration: BoxDecoration(
          color: widget.bgColor,
          borderRadius: getBorderRadius(),
          boxShadow: widget.boxShadow ??
              [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 2,
                  offset: Offset(0, 0.7),
                ),
              ],
        ),
        child: ClipRRect(
          borderRadius: getBorderRadius(),
          child: widget.child,
        ),
      );
    }

    return widget.onTap != null
        ? GestureDetector(
            onTap: widget.onTap ?? () {},
            child: getShadowContainer(),
          )
        : getShadowContainer();
  }
}
