import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

extension SizeExtensions on num {
  double get h => this * SizeConfig.screenHeight / 812;

  double get w => this * SizeConfig.screenWidth / 375;

  double get sp => this * SizeConfig.textScale;
}

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double textScale;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    textScale = _mediaQueryData.textScaleFactor;
  }
}
