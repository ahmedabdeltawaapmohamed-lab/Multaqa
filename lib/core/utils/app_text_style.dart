import 'package:flutter/material.dart';
import 'package:multaqa/core/utils/app_color.dart';

abstract class CustomTextStyle {
  static var dancingScript400Style64 = TextStyle(
      color: AppColor.background_profile,
      fontSize: 80,
      fontWeight: FontWeight.w500,
      fontFamily: 'DancingScript',
      decoration: TextDecoration.none);
  static var AsapSharp = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w200,
    fontFamily: 'AsapSharp',
  );
  static var AsapSharp300 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w300,
    fontFamily: 'AsapSharp',
  );
  static var AsapSharpfname = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    fontFamily: 'AsapSharp',
    color: AppColor.buttoms_profile,
  );
}
