import 'dart:ui';
import 'package:poc_demo/constants/text_style_constant.dart';
import 'package:poc_demo/constants/color.dart';
import 'package:poc_demo/utils/dimens.dart';
import 'package:poc_demo/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// for text filed
Widget textFieldForm({
  required TextEditingController controller,
  TextInputType keyboardType = TextInputType.text,
  String? hint,
  FormFieldValidator<String>? validator,
  bool enabled = true,
  int? maxLength,
  FocusNode? focusNode,
  int? maxLines = 1,
  TextCapitalization textCapitalization = TextCapitalization.none,
  Widget? suffixIcon,
  // FocusNode? destinationFocusNode,
  TextInputAction? textInputAction,
  Function? onChange,
}) {
  return TextFormField(
    style: textBlack(),
    validator: validator,
    controller: controller,
    enabled: enabled,
    textInputAction: textInputAction,
    focusNode: focusNode,
    maxLength: maxLength,
    maxLines: maxLines,
    textCapitalization: textCapitalization,
    onChanged: (newValue) {
      if (onChange != null) {
        onChange();
      }
    },
    onFieldSubmitted: (value) {
      // focusNode?.unfocus();
      // if (destinationFocusNode != null) {
      //   FocusScope.of(Get.context!).requestFocus(destinationFocusNode);
      // }
    },
    keyboardType: keyboardType,
    textAlignVertical: TextAlignVertical.center,
    decoration: InputDecoration(
      suffixIcon: suffixIcon,
      counterText: "",
      contentPadding: const EdgeInsets.only(right: size_20),
      alignLabelWithHint: true,
      hintText: hint,
      hintStyle: textGrey(),
      border: const OutlineInputBorder(borderSide: BorderSide.none),
    ),
  );
}

// used to create a normal button
Widget normalButton(
    {required String title,
    required Function callBack,
    double? height,
    double? width,
    double cornerRadius = size_1,
    double elevation = elevation_05,
    double textSize = size_18,
    Color buttonColor = colorPrimary,
    Color textColor = colorWhite,
    bool wrap = false,
    double? padding}) {
  return RawMaterialButton(
    autofocus: false,
    constraints: BoxConstraints(
      minHeight: wrap ? 0 : height ?? size_8,
      minWidth: wrap ? 0 : width ?? double.maxFinite,
    ),
    onPressed: () {
      callBack();
    },
    fillColor: buttonColor,
    elevation: elevation,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(
        AppUtils.appUtilsInstance.getPercentageSize(
          percentage: cornerRadius,
        ),
      ),
    ),
    child: Padding(
      padding: EdgeInsets.all(padding ??
          AppUtils.appUtilsInstance.getPercentageSize(
            percentage: size_1_5,
          )),
      child: textWidget(title,
          style: textCustom(
            color: textColor,
            size: textSize,
            textStyleEnum: TextStyleEnum.semiBold,
          )),
    ),
  );
}

// used to create a normal button
Widget outlinedButton(
    {required String title,
    required Function callBack,
    double? height,
    double? width,
    double cornerRadius = size_1,
    double elevation = elevation_05,
    double textSize = size_18,
    Color buttonColor = colorPrimary,
    Color borderColor = colorWhite,
    Color textColor = colorWhite,
    bool wrap = false,
    double? padding}) {
  return RawMaterialButton(
    autofocus: false,
    constraints: BoxConstraints(
      minHeight: wrap ? 0 : height ?? size_8,
      minWidth: wrap ? 0 : width ?? double.maxFinite,
    ),
    onPressed: () {
      callBack();
    },
    fillColor: buttonColor,
    elevation: elevation,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppUtils.appUtilsInstance.getPercentageSize(
            percentage: cornerRadius,
          ),
        ),
        side: const BorderSide(width: size_1, color: colorPrimary)),
    child: Padding(
      padding: EdgeInsets.all(padding ??
          AppUtils.appUtilsInstance.getPercentageSize(
            percentage: size_1_5,
          )),
      child: textWidget(title,
          style: textCustom(
            color: textColor,
            size: textSize,
            textStyleEnum: TextStyleEnum.semiBold,
          )),
    ),
  );
}

// for spacing
Widget spacing({
  double? size = size_2,
  bool isForWidth = false,
}) {
  return SizedBox(
    height: (isForWidth == false)
        ? AppUtils.appUtilsInstance.getPercentageSize(ofWidth: false, percentage: size)
        : size_0,
    width: (isForWidth == true)
        ? AppUtils.appUtilsInstance.getPercentageSize(ofWidth: true, percentage: size)
        : size_0,
  );
}

// to show text
Widget textWidget(
  String title, {
  TextStyle? style,
  TextAlign textAlign = TextAlign.left,
  TextOverflow? textOverflow,
}) {
  return Text(
    title,
    style: style,
    textAlign: textAlign,
    overflow: textOverflow,
  );
}



// container with gradient background
Widget getContainerWithGradient(
    {required Widget child,
    double? height,
    bool bottomLeftRound = false,
    bool bottomRightRound = false}) {
  return Container(
    height: (height != null)
        ? AppUtils.appUtilsInstance.getPercentageSize(percentage: height)
        : double.infinity,
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(
          AppUtils.appUtilsInstance.getPercentageSize(
            percentage: bottomLeftRound ? size_5 : size_0,
          ),
        ),
        bottomRight: Radius.circular(
          AppUtils.appUtilsInstance.getPercentageSize(
            percentage: bottomRightRound ? size_5 : size_0,
          ),
        ),
      ),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          colorGradient1,
          colorGradient2,
        ],
      ),
    ),
    child: child,
  );
}

// back icon button
Widget getBackButtonWidget({Function? callback}) {
  return InkWell(
    onTap: (callback == null)
        ? () {
            Get.back();
          }
        : () {
            callback();
          },
    child: Padding(
      padding: EdgeInsets.all(AppUtils.appUtilsInstance
          .getPercentageSize(ofWidth: false, percentage: size_1_5)),
      child: Icon(
        Icons.arrow_back_rounded,
        color: colorWhite,
        size: AppUtils.appUtilsInstance
            .getPercentageSize(ofWidth: false, percentage: size_4),
      ),
    ),
  );
}

//method to show or text and two vertical line left & right side
Widget dividerWithCenterText({String? centerTitle}) {
  return Row(
    children: <Widget>[
      SizedBox(
        width: AppUtils.appUtilsInstance
            .getPercentageSize(ofWidth: true, percentage: size_3),
      ),
      const Expanded(
        child: Divider(
          color: colorIconBlack,
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(
            horizontal: AppUtils.appUtilsInstance
                .getPercentageSize(ofWidth: true, percentage: size_3)),
        child: textWidget(
          centerTitle ?? "Or",
          style: textCustom(color: colorIconBlack),
        ),
      ),
      const Expanded(
        child: Divider(
          color: colorIconBlack,
        ),
      ),
      SizedBox(
        width: AppUtils.appUtilsInstance
            .getPercentageSize(ofWidth: true, percentage: size_3),
      ),
    ],
  );
}

// fot custom dialog with blur background
getCustomDialogWidget({
  required Widget child,
  bool barrierDismissible = true,
  bool showPadding = true,
}) {
  showDialog(
      barrierDismissible: barrierDismissible,
      context: Get.context!,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async {
            return barrierDismissible;
          },
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
            child: AlertDialog(
              backgroundColor: colorBackground,
              contentPadding: showPadding
                  ? AppUtils.appUtilsInstance.commonPadding()
                  : EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppUtils.appUtilsInstance.getPercentageSize(
                percentage: size_2_5,
              ))),
              content: SingleChildScrollView(
                child: child,
              ),
            ),
          ),
        );
      });
}



// text row with center dot
Widget centerDotTextsRow({
  required String value1,
  required String value2,
  TextStyle? value1Style,
  TextStyle? value2Style,
  bool fromHome = false,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisSize: MainAxisSize.max,
    children: [
      textWidget(value1, style: value1Style ?? textBlack()),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: size_6),
        child: Container(
          height: size_5,
          width: size_5,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: colorBlack,
          ),
        ),
      ),
      (fromHome == false)
          ? Expanded(
              child: textWidget(
                value2,
                style: value2Style ?? textBlack(),
                textOverflow: TextOverflow.ellipsis,
              ),
            )
          : textWidget(
              value2,
              style: value2Style ?? textBlack(),
              textOverflow: TextOverflow.ellipsis,
            ),
    ],
  );
}

// common color app bar
AppBar commonColorAppBar({Color? color}) {
  return AppBar(
    backgroundColor: color ?? colorPrimary,
    toolbarHeight: 0,
    elevation: 0,
  );
}



// // round image widget for user images
// Widget roundImageWidget({double size = size_4, String? image}) {
//   return Container(
//     height: AppUtils.appUtilsInstance.getPercentageSize(
//       percentage: size,
//     ),
//     width: AppUtils.appUtilsInstance.getPercentageSize(
//       percentage: size,
//     ),
//     decoration: BoxDecoration(
//       border: Border.all(width: size_2, color: colorWhite),
//       shape: BoxShape.circle,
//       color: colorBackground,
//       image: const DecorationImage(
//         image: AssetImage(placeholderBack),
//         fit: BoxFit.cover,
//       ),
//     ),
//     child: (image?.isNotEmpty == true)
//         ? Container(
//       clipBehavior: Clip.antiAliasWithSaveLayer,
//       decoration: const BoxDecoration(shape: BoxShape.circle),
//       child: Image.network(
//         image ?? '',
//         fit: BoxFit.cover,
//         loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
//           if (loadingProgress == null) {
//             return child;
//           }
//           return const Center(
//             child: Padding(
//               padding: EdgeInsets.all(size_1),
//               child: CircularProgressIndicator(
//                 // value: loadingProgress.expectedTotalBytes != null
//                 //     ? loadingProgress.cumulativeBytesLoaded /
//                 //     loadingProgress.expectedTotalBytes!
//                 //     : null,
//               ),
//             ),
//           );
//         },
//         errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
//           // Appropriate logging or analytics, e.g.
//           // myAnalytics.recordError(
//           //   'An error occurred loading "https://example.does.not.exist/image.jpg"',
//           //   exception,
//           //   stackTrace,
//           // );
//           return Image.asset(
//             userProfileIcon,
//             fit: BoxFit.contain,
//           );
//         },
//       ),
//     )
//         : Container(
//       clipBehavior: Clip.antiAliasWithSaveLayer,
//       decoration: const BoxDecoration(shape: BoxShape.circle),
//       child: Image.asset(
//         userProfileIcon,
//         fit: BoxFit.contain,
//       ),
//     ),
//   );
// }
