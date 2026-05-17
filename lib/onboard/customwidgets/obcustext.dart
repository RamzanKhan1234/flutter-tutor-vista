import 'package:flutter/material.dart';

class OnboardCustomText extends StatelessWidget {
  final String? txt;
  final Color? txtClr;
  final double? fontsize;
  final FontWeight? fontweight;
  const OnboardCustomText({
    super.key,
    this.txt,
    this.txtClr,
    this.fontsize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt!,
      style: TextStyle(
        color: txtClr,
        fontSize: fontsize,
        fontWeight: fontweight,
      ),
    );
  }
}
