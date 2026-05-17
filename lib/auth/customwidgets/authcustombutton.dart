import 'package:flutter/material.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class Authcustombutton extends StatelessWidget {
  final double? wth;
  final double? ght;
  final Color? color;
  final double? borderradiou;
  final String? txt;
  final Color? txtclr;

  // 🔥 optional image
  final String? imagePath;

  // 🔥 NEW optional border
  final Color? borderColor;
  final double? borderWidth;

  const Authcustombutton({
    super.key,
    this.wth,
    this.ght,
    this.color,
    this.borderradiou,
    this.txt,
    this.txtclr,
    this.imagePath,
    this.borderColor,
    this.borderWidth,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Container(
      width: wth,
      height: ght,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderradiou ?? 10),

        // 🔥 Border only if provided
        border: borderColor != null
            ? Border.all(
                color: borderColor!,
                width: borderWidth ?? 1 * SizeConfig.scale,
              )
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (imagePath != null) ...[
            Image.asset(
              imagePath!,
              height: 20 * SizeConfig.scale,
              width: 20 * SizeConfig.scale,
            ),
            SizedBox(width: 8 * SizeConfig.scale),
          ],
          Text(
            txt ?? "",
            style: TextStyle(color: txtclr ?? Colors.black, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
