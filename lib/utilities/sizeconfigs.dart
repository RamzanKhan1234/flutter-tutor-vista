import 'package:flutter/material.dart';

class SizeConfig {
  static late double screenWidth;
  static late double screenHeight;
  static late double scale;

  static void init(BuildContext contex) {
    screenHeight = MediaQuery.of(contex).size.height;
    screenWidth = MediaQuery.of(contex).size.width;
    scale = screenWidth / 360;
  }
}
