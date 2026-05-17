import 'package:flutter/material.dart';

class OnBoardCustomButton extends StatelessWidget {
  final double? wth;
  final double? ght;
  final Color? color;
  final double? borderradiou;
  final String? txt;
  final Color? txtclr;
  const OnBoardCustomButton({
    super.key,
    this.wth,
    this.ght,
    this.color,
    this.borderradiou,
    this.txt,
    this.txtclr,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: wth,
      height: ght,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderradiou!),
      ),
      child: Center(
        child: Text(txt!, style: TextStyle(color: txtclr)),
      ),
    );
  }
}
