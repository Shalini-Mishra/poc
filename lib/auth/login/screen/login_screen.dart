import 'package:flutter/material.dart';
import 'package:poc_demo/auth/login/controller/login_controller.dart';
import 'package:poc_demo/widget/base_widget.dart';
import 'package:get/get.dart';
import 'package:poc_demo/utils/dimens.dart';
import 'package:poc_demo/utils/app_utils.dart';
import 'package:poc_demo/widget/common_widget.dart';
import 'package:poc_demo/constants/color.dart';
import 'package:poc_demo/constants/text_style_constant.dart';

class LoginScreen extends BaseWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LogInController>(builder: (LogInController controller) {

      return WillPopScope(
        onWillPop: () async {
     // controller.actionForSignUpClick();
      return false;
        },
        child: Scaffold(
        appBar: _showAppBar(controller),
        body: Column(
          children: [
            spacing(size: size_4),
            _phoneNumberView(controller),
            spacing(size: size_3),
            Padding(
              padding: AppUtils.appUtilsInstance.commonSymmetricPadding(),
              child: normalButton(
                title:"Continue",
                textColor: colorWhite,
                buttonColor: colorPrimary,
                callBack: () {
                 // controller.actionForContinueClick();
                },
              ),
            ),
          ],
        ),
      ),
        
      );
    });
  }

  // to show phone number view
  Widget _phoneNumberView(LogInController controller) {
    return Container(
      padding: EdgeInsets.only(
        left: AppUtils.appUtilsInstance.getPercentageSize(
          percentage: size_2,
        ),
      ),
      color: colorWhite,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
           Expanded(
              child: textFieldForm(
                  controller: controller.phoneNumberController,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.phone,
                  hint:'Username'),
            ),
          ],
        ),
      ),
    );
  }

  //this method is used to return the show app bar
  PreferredSizeWidget _showAppBar(LogInController controller) {
    return AppUtils.appUtilsInstance.getAppBar(
        appBarTitle: "Log In",
        defaultLeadIconPressed: () {
         // controller.actionForSignUpClick();
        });
  }


}
