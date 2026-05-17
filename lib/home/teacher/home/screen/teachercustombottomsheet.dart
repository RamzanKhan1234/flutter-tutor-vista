import 'package:flutter/material.dart';
import 'package:tutor_vista/home/teacher/customwidget/teacgercustombutton.dart';
import 'package:tutor_vista/home/teacher/customwidget/teachercustomtext.dart';
import 'package:tutor_vista/home/teacher/customwidget/teachercustomtextformfeild.dart';

class Teachercustombottomsheet extends StatelessWidget {
  const Teachercustombottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 600,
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
              height: 5,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Icon(Icons.filter_alt_outlined),
              SizedBox(width: 5),
              TeacherCustomText(
                fontsize: 18,
                fontweight: FontWeight.w700,
                txt: 'Filter',
              ),
              Spacer(),
              Icon(Icons.close),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 50,
            child: TeacherCustomTextFormFeild(
              hintText: 'Location',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 50,
            child: TeacherCustomTextFormFeild(
              hintText: 'Experience',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 50,
            child: TeacherCustomTextFormFeild(
              hintText: 'School',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 50,
            child: TeacherCustomTextFormFeild(
              hintText: 'Name',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 50,
            child: TeacherCustomTextFormFeild(
              hintText: 'Subject',
              suffixIcon: Icon(Icons.chevron_right),
            ),
          ),

          Spacer(),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TeacherCustomButton(
                ght: 35,
                wth: 120,
                txt: 'Done',
                txtclr: Colors.white,
                color: Colors.black,
                borderradiou: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
