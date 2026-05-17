import 'package:flutter/material.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustombutton.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomtextformfeild.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomtextwidget.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class ButtomSheetWidget extends StatelessWidget {
  const ButtomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Container(
      padding: EdgeInsets.all(20 * SizeConfig.scale),
      height: 600 * SizeConfig.scale,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Top drag indicator
          Center(
            child: Container(
              height: 5 * SizeConfig.scale,
              width: 50 * SizeConfig.scale,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10 * SizeConfig.scale),
              ),
            ),
          ),

          SizedBox(height: 20 * SizeConfig.scale),

          Row(
            children: [
              Icon(Icons.filter_alt_outlined),
              SizedBox(width: 5 * SizeConfig.scale),
              StudentCustomTextWidget(
                fontsize: 18 * SizeConfig.scale,
                fontweight: FontWeight.w700,
                txt: 'Filter',
              ),
              Spacer(),
              Icon(Icons.close),
            ],
          ),
          SizedBox(height: 20 * SizeConfig.scale),
          SizedBox(
            height: 50 * SizeConfig.scale,
            child: StudentCustomTextFormFeild(
              hintText: 'Location',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),
          SizedBox(height: 10 * SizeConfig.scale),
          SizedBox(
            height: 50 * SizeConfig.scale,
            child: StudentCustomTextFormFeild(
              hintText: 'Experience',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),
          SizedBox(height: 10 * SizeConfig.scale),
          SizedBox(
            height: 50 * SizeConfig.scale,
            child: StudentCustomTextFormFeild(
              hintText: 'School',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),
          SizedBox(height: 10 * SizeConfig.scale),
          SizedBox(
            height: 50 * SizeConfig.scale,
            child: StudentCustomTextFormFeild(
              hintText: 'Name',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),
          SizedBox(height: 10 * SizeConfig.scale),
          SizedBox(
            height: 50 * SizeConfig.scale,
            child: StudentCustomTextFormFeild(
              hintText: 'Subject',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),

          Spacer(),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              StudentCustomButtonWidget(
                ght: 35 * SizeConfig.scale,
                wth: 120 * SizeConfig.scale,
                txt: 'Done',
                txtclr: Colors.white,
                color: Colors.black,
                borderradiou: 20 * SizeConfig.scale,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
