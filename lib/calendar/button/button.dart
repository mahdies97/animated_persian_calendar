import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ButtonWidget extends StatelessWidget {
  bool signedPressed;
  bool disabled;
  String title;
  double? fontSize;
  Color? backgroundColor;
  Color? splashColor;
  LoadingType loadingType;
  final bool isGradient;

  /// if true then the widget automatically set a default gradient to button if set to false then the widget check the
  /// [gradient] field and if it is true it will set it but if not the gradient will be null
  final bool setDefaultGradient;
  final double? borderRadius;
  final LinearGradient? gradient;
  final TextStyle? textStyle;
  final Color? borderColor;

  ///height in 0.xx format or in const double format
  ///
  /// NOTE: if height is less than 1.0 then the data is counted as 0.xx
  double height;

  ///width in 0.xx format or in const double format
  ///
  /// NOTE: if width is less than 1.0 then the data is counted as 0.xx
  double width;
  BoxConstraints constraints;
  void Function()? onPressed;

  ButtonWidget({
    super.key,
    this.signedPressed = false,
    this.onPressed,
    required this.title,
    required this.constraints,
    required this.width,
    required this.height,
    this.fontSize,
    this.disabled = false,
    this.backgroundColor,
    this.textStyle,
    this.splashColor,
    this.loadingType = LoadingType.motion,
    this.isGradient = false,
    this.gradient,
    this.borderRadius,
    this.borderColor,
    this.setDefaultGradient = true,
  });

  double _checkTheHeightAndWidth({required DimensionsType type}) {
    switch (type) {
      case DimensionsType.width:
        if (width <= 1.0) {
          return constraints.maxWidth * width;
        } else {
          return width;
        }
        break;
      case DimensionsType.height:
        if (height <= 1.0) {
          return constraints.maxHeight * height;
        } else {
          return height;
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    return isGradient
        ? Container(
            clipBehavior: Clip.antiAlias,
            width: _checkTheHeightAndWidth(type: DimensionsType.width),
            height: _checkTheHeightAndWidth(type: DimensionsType.height),
            alignment: signedPressed ? Alignment.center : null,
            decoration: BoxDecoration(
              gradient: gradient ?? (setDefaultGradient
                        ? LinearGradient(
                            colors: disabled
                                ? [Colors.white, Colors.blueGrey]
                                : [Colors.teal, Colors.cyan],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null),
              color: gradient == null ? backgroundColor : null,
              borderRadius: BorderRadius.circular(
                isGradient ? borderRadius ?? 8 : 8,
              ),
              border: Border.all(color: borderColor ?? Colors.transparent),
            ),
            child: signedPressed
                ? SizedBox(
                    width:
                        _checkTheHeightAndWidth(type: DimensionsType.width) *
                        0.2,
                    height:
                        _checkTheHeightAndWidth(type: DimensionsType.width) *
                        0.2,
                    child: CircularProgressIndicator(color: Colors.white),
                  )
                : TextButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        Colors.transparent,
                      ),
                      shadowColor: WidgetStateProperty.all(Colors.transparent),
                      elevation: WidgetStateProperty.all(5),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0),
                        ),
                      ),
                    ),
                    onPressed: disabled
                        ? null
                        : () {
                            onPressed != null ? onPressed!() : null;
                          },
                    child: FittedBox(
                      key: const Key("buttonText"),
                      fit: BoxFit.scaleDown,
                      child: Text(
                        title,
                        style: textStyle ?? TextStyle(fontSize: fontSize ?? 16),
                      ),
                    ),
                  ),
          )
        : MaterialButton(
            splashColor: splashColor,
            color: backgroundColor ?? Colors.black,
            colorBrightness: Brightness.dark,
            minWidth: _checkTheHeightAndWidth(type: DimensionsType.width),
            height: _checkTheHeightAndWidth(type: DimensionsType.height),
            onPressed: disabled
                ? null
                : () {
                    onPressed != null ? onPressed!() : null;
                  },
            disabledColor: Colors.grey,
            disabledTextColor: Colors.white.withAlpha((0.7 * 255).round()),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.ease,
              switchOutCurve: Curves.ease,
              child: signedPressed
                  ? loadingType == LoadingType.motion
                        ? Lottie.asset(
                            'assets/motions/taxi.json',
                            alignment: Alignment.center,
                            key: const Key("lottie"),
                            height: _checkTheHeightAndWidth(
                              type: DimensionsType.height,
                            ),
                            frameRate: FrameRate.max,
                          )
                        : Center(child: CircularProgressIndicator())
                  : FittedBox(
                      key: const Key("buttonText"),
                      fit: BoxFit.scaleDown,
                      child: Text(
                        title,
                        style: textStyle ?? TextStyle(fontSize: fontSize ?? 16),
                      ),
                    ),
            ),
          );
  }
}

enum DimensionsType { width, height }

enum LoadingType { motion, loading }
