import 'package:flutter/material.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class AuthCustomText extends StatelessWidget {
  final String? txt;
  final Color? txtClr;
  final double? fontsize;
  final FontWeight? fontweight;
  const AuthCustomText({
    super.key,
    this.txt,
    this.txtClr,
    this.fontsize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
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
