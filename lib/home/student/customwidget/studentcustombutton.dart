import 'package:flutter/material.dart';

class StudentCustomButtonWidget extends StatelessWidget {
  final double? wth;
  final double? ght;
  final Color? color;
  final double? borderradiou;
  final String? txt;
  final Color? txtclr;

  // 🔥 NEW (text style optional)
  final double? fontSize;
  final FontWeight? fontWeight;

  // 🔥 optional image
  final String? imagePath;

  // 🔥 optional border
  final Color? borderColor;
  final double? borderWidth;

  const StudentCustomButtonWidget({
    super.key,
    this.wth,
    this.ght,
    this.color,
    this.borderradiou,
    this.txt,
    this.txtclr,
    this.fontSize,
    this.fontWeight,
    this.imagePath,
    this.borderColor,
    this.borderWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: wth,
      height: ght,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderradiou ?? 10),
        border: borderColor != null
            ? Border.all(color: borderColor!, width: borderWidth ?? 1)
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (imagePath != null) ...[
            Image.asset(imagePath!, height: 20, width: 20),
            const SizedBox(width: 8),
          ],
          Text(
            txt ?? "",
            style: TextStyle(
              color: txtclr ?? Colors.black,
              fontSize: fontSize ?? 14, // 👈 default
              fontWeight: fontWeight ?? FontWeight.normal, // 👈 default
            ),
          ),
        ],
      ),
    );
  }
}
