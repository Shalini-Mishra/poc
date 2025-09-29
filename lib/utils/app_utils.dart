
import 'package:get/get.dart';
import 'dimens.dart';
import 'package:flutter/material.dart';
import 'package:poc_demo/constants/color.dart';
import 'package:poc_demo/constants/text_style_constant.dart';
import 'package:poc_demo/widget/common_widget.dart';

class AppUtils {
  static final AppUtils _appUtils = AppUtils();

  static AppUtils get appUtilsInstance => _appUtils;




  // get percentage size
  double getPercentageSize({double? percentage = size_0, bool ofWidth = false}) {
    if (ofWidth) {
      return (Get.width * percentage!) / 100;
    } else {
      return (Get.height * percentage!) / 100;
    }
  }

//common padding
  EdgeInsetsGeometry commonPadding({percentage = size_2, bool ofWidth = false}) {
    return EdgeInsets.all(
      AppUtils.appUtilsInstance
          .getPercentageSize(percentage: percentage, ofWidth: ofWidth),
    );
  }

  //common padding
  EdgeInsetsGeometry commonSymmetricPadding({bool forWidth = true}) {
    return EdgeInsets.symmetric(
        horizontal: AppUtils.appUtilsInstance.getPercentageSize(
          percentage: forWidth ? size_2 : size_0,
        ),
        vertical: AppUtils.appUtilsInstance.getPercentageSize(
          percentage: forWidth ? size_0 : size_2,
        ));
  }



  // default app bar
  AppBar getAppBar(
      {String appBarTitle = "", // app bar title
      TextStyle? appBarTitleStyle, // app bar title text style
      Function? defaultLeadIconPressed, // if default icon set then customize tap
      Widget? leadingWidget, // customize leading widget
      Icon? defaultLeadingIcon, // change leading icon from back pressed to other
      Color?
          defaultLeadingIconColor, // change default leading icon color from white to other
      double elevation = elevation_05,
      Color? backGroundColor, // app bar background color
      bool? centerTitle = true,
      List<Widget>? actionWidgets,
      bool? popScreenOnTapOfLeadingIcon = true, // send it false if you want tap
      Widget? appBarTitleWidget}) {
    return AppBar(
      backgroundColor: backGroundColor ?? colorWhite,
      elevation: elevation,
      shadowColor: colorShadow.withBlue(4),
      centerTitle: centerTitle,
      title: appBarTitleWidget ??
          textWidget(
            appBarTitle,
            style: appBarTitleStyle ??
                textBlack(size: size_18, textStyleEnum: TextStyleEnum.bold),
          ),
      leading: leadingWidget ??
          IconButton(
            onPressed: () {
              if (popScreenOnTapOfLeadingIcon == true && defaultLeadIconPressed == null) {
                Get.back();
              }
              if (defaultLeadIconPressed != null) defaultLeadIconPressed();
            },
            icon: defaultLeadingIcon ??
                Icon(
                  Icons.arrow_back_rounded,
                  size: AppUtils.appUtilsInstance.getPercentageSize(percentage: size_3_5),
                  color: defaultLeadingIconColor ?? colorPrimary,
                ),
          ),
      actions: actionWidgets,
    );
  }





}