import 'package:flutter/material.dart';

const Color colorPrimary = Color(0xFF27ACE3);
const Color colorPrimaryDark = Color(0xFF007DB0);
const Color colorAccent = Color(0xFFFCC31E);
const Color colorGreen = Color(0xFF2FA353);
const Color colorRed = Color(0xFFFF5050);
const Color colorBackground = Color(0xFFF9F9F9);
const Color colorBlack = Color(0xFF000000);
const Color colorWhite = Color(0xFFFFFFFF);
const Color colorGrey = Color(0xFF2D2D2D);
const Color colorGradient1 = Color(0xFF00AEEE);
const Color colorGradient2 = Color(0xFF3DB9C7);
const Color colorTextBlack = Color(0xFF2D2D2D);
const Color colorTextGrey = Color(0xFF7A7A7A);
const Color colorIconBlack = Color(0xFF2F3333);
const Color colorBorder = Color(0xFFDDDDDD);
const Color colorShadow = Color(0xFF000029);
const Color colorDivider = Color(0xFF707070);
const Color cardColor = Color(0xFF464B5D);

LinearGradient buttonEnableGradient = const LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight, // 10% of the width, so there are ten blinds.
  colors: <Color>[colorGradient1, colorGradient2], // red to yellow
  tileMode: TileMode.mirror, // repeats the gradient over the canvas
);
