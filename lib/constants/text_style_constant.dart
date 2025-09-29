import 'package:flutter/material.dart';
import 'package:poc_demo/utils/dimens.dart';
import 'color.dart';
enum TextStyleEnum { regular, semiBold, bold }

extension TextStyleExtension on TextStyleEnum {
  FontWeight get value {
    switch (this) {
      case TextStyleEnum.regular:
        return FontWeight.w400;
      case TextStyleEnum.semiBold:
        return FontWeight.w600;
      case TextStyleEnum.bold:
        return FontWeight.w800;
    }
  }
}

TextStyle textGrey({
  double size = size_14,
  TextStyleEnum textStyleEnum = TextStyleEnum.regular,
}) {
  return TextStyle(
    fontSize: size,
    color: colorTextGrey,
    fontWeight: textStyleEnum.value,
    //fontFamily: adelleSansEXT,
  );
}

TextStyle textBlack({
  double size = size_14,
  TextStyleEnum textStyleEnum = TextStyleEnum.regular,
}) {
  return TextStyle(
    fontSize: size,
    color: colorTextBlack,
    fontWeight: textStyleEnum.value,
   // fontFamily: adelleSansEXT,
  );
}


TextStyle textCustom({
  double size = size_14,
  Color? color,
  TextStyleEnum textStyleEnum = TextStyleEnum.regular,
}) {
  return TextStyle(
      fontSize: size,
      fontWeight: textStyleEnum.value,
      color: color ?? colorPrimary,
      decoration: TextDecoration.none);
}