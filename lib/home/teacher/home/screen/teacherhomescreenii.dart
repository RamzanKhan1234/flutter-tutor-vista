import 'package:flutter/material.dart';
import 'package:tutor_vista/home/teacher/customwidget/teachercustomtext.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class TeacherHomeScreenII extends StatelessWidget {
  const TeacherHomeScreenII({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          TeacherCustomText(
            fontweight: FontWeight.w500,
            fontsize: 18 * SizeConfig.scale,
            txt: 'Job',
          ),
          SizedBox(width: 140 * SizeConfig.scale),
          Container(
            height: 38 * SizeConfig.scale,
            width: 120 * SizeConfig.scale,
            decoration: BoxDecoration(
              color: Color(0xff3C493D),
              borderRadius: BorderRadius.circular(20 * SizeConfig.scale),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset('assets/image/home/screen2/homeii.png'),
                SizedBox(width: 5 * SizeConfig.scale),

                TeacherCustomText(
                  txt: 'Message',
                  fontweight: FontWeight.w400,
                  fontsize: 12 * SizeConfig.scale,
                  txtClr: Colors.white,
                ),
              ],
            ),
          ),
          SizedBox(width: 15 * SizeConfig.scale),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 20 * SizeConfig.scale,
          right: 20 * SizeConfig.scale,
        ),
        child: Container(
          color: Colors.white,
          height: MediaQuery.sizeOf(context).height * 1 * SizeConfig.scale,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10 * SizeConfig.scale),
              TeacherCustomText(
                txt: 'Online Subject tutor required in -',
                fontweight: FontWeight.w700,
                fontsize: 14 * SizeConfig.scale,
                txtClr: Colors.black,
              ),
              TeacherCustomText(
                txt: 'Johar Town, Lahore',
                fontweight: FontWeight.w700,
                fontsize: 14 * SizeConfig.scale,
                txtClr: Colors.black,
              ),
              SizedBox(height: 15 * SizeConfig.scale),
              Row(
                children: [
                  TeacherCustomText(
                    txt: 'Posted Date:',
                    fontweight: FontWeight.w400,
                    fontsize: 10 * SizeConfig.scale,
                    txtClr: Color(0xff5A5A5A),
                  ),
                  SizedBox(width: 8 * SizeConfig.scale),
                  TeacherCustomText(
                    txt: '06 Feb, 2025',
                    fontweight: FontWeight.w700,
                    fontsize: 10 * SizeConfig.scale,
                    txtClr: Color(0xff5A5A5A),
                  ),
                ],
              ),
              SizedBox(height: 5 * SizeConfig.scale),

              Row(
                children: [
                  TeacherCustomText(
                    txt: 'Status:',
                    fontweight: FontWeight.w400,
                    fontsize: 10 * SizeConfig.scale,
                    txtClr: Color(0xff5A5A5A),
                  ),
                  SizedBox(width: 8 * SizeConfig.scale),
                  TeacherCustomText(
                    txt: 'Active',
                    fontweight: FontWeight.w700,
                    fontsize: 10 * SizeConfig.scale,
                    txtClr: Color(0xff5A5A5A),
                  ),
                ],
              ),
              SizedBox(height: 5 * SizeConfig.scale),
              TeacherCustomText(
                txt: 'Rs 4,000/hour',
                fontweight: FontWeight.w700,
                fontsize: 12 * SizeConfig.scale,
                txtClr: Colors.black,
              ),
              SizedBox(height: 5 * SizeConfig.scale),
              Row(
                children: [
                  Icon(Icons.location_on),
                  SizedBox(width: 5 * SizeConfig.scale),
                  TeacherCustomText(
                    txt: 'Johar town, Lahore, Punjab, Pakistan',
                    fontweight: FontWeight.w400,
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff5A5A5A),
                  ),
                ],
              ),
              SizedBox(height: 15 * SizeConfig.scale),
              Container(
                height: 1 * SizeConfig.scale,
                width: double.infinity,
                color: Color(0xffC8D4C9),
              ),
              SizedBox(height: 15 * SizeConfig.scale),
              Row(
                children: [
                  // SizedBox(width: 5),
                  // Image.asset('assets/image/home/screen2/homeiii.png'),
                  SizedBox(width: 5 * SizeConfig.scale),
                  TeacherCustomText(
                    txt: 'Suggested job',
                    fontweight: FontWeight.w400,
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff3C493D),
                  ),
                ],
              ),

              Container(
                height: 200 * SizeConfig.scale,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xffF2F2F2),
                  borderRadius: BorderRadius.circular(20 * SizeConfig.scale),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: 20 * SizeConfig.scale,
                        right: 20 * SizeConfig.scale,
                        top: 20 * SizeConfig.scale,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              TeacherCustomText(
                                txt: 'Online Subject tutor required in -',
                                fontweight: FontWeight.w700,
                                fontsize: 14 * SizeConfig.scale,
                                txtClr: Colors.black,
                              ),
                              // Spacer(),
                              // Image.asset(
                              //   'assets/image/home/screen2/homei.png',
                              // ),
                            ],
                          ),
                          TeacherCustomText(
                            txt: 'Johar Town, Lahore',
                            fontweight: FontWeight.w700,
                            fontsize: 14 * SizeConfig.scale,
                            txtClr: Colors.black,
                          ),
                          SizedBox(height: 10 * SizeConfig.scale),

                          Row(
                            children: [
                              TeacherCustomText(
                                txt: 'Posted Date:',
                                fontweight: FontWeight.w400,
                                fontsize: 10 * SizeConfig.scale,
                                txtClr: Color(0xff5A5A5A),
                              ),
                              SizedBox(width: 8 * SizeConfig.scale),
                              TeacherCustomText(
                                txt: '06 Feb, 2025',
                                fontweight: FontWeight.w700,
                                fontsize: 10 * SizeConfig.scale,
                                txtClr: Color(0xff5A5A5A),
                              ),
                              SizedBox(width: 20 * SizeConfig.scale),
                              TeacherCustomText(
                                txt: 'Status:',
                                fontweight: FontWeight.w400,
                                fontsize: 10 * SizeConfig.scale,
                                txtClr: Color(0xff5A5A5A),
                              ),
                              SizedBox(width: 8 * SizeConfig.scale),
                              TeacherCustomText(
                                txt: 'Active',
                                fontweight: FontWeight.w700,
                                fontsize: 10 * SizeConfig.scale,
                                txtClr: Color(0xff5A5A5A),
                              ),
                            ],
                          ),

                          SizedBox(height: 5 * SizeConfig.scale),

                          TeacherCustomText(
                            txt: 'Rs 4,000/hour',
                            fontweight: FontWeight.w700,
                            fontsize: 12 * SizeConfig.scale,
                            txtClr: Colors.black,
                          ),
                          SizedBox(height: 5 * SizeConfig.scale),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(Icons.location_on),
                              TeacherCustomText(
                                txt: 'Johar town, Lahore, Punjab, Pakistan',
                                fontweight: FontWeight.w400,
                                fontsize: 12 * SizeConfig.scale,
                                txtClr: Color(0xff5A5A5A),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 48 * SizeConfig.scale,
                            // width: MediaQuery.sizeOf(context).width * 0.44,
                            decoration: BoxDecoration(
                              color: Color(0xff3C493D),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(
                                  20 * SizeConfig.scale,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/image/home/screen2/homeii.png',
                                ),
                                SizedBox(width: 5 * SizeConfig.scale),

                                TeacherCustomText(
                                  txt: 'Message',
                                  fontweight: FontWeight.w400,
                                  fontsize: 12 * SizeConfig.scale,
                                  txtClr: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 48 * SizeConfig.scale,
                            // width: MediaQuery.sizeOf(context).width * 0.44,
                            decoration: BoxDecoration(
                              color: Color(0xffC8D4C9),
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(
                                  20 * SizeConfig.scale,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // Image.asset(
                                //   'assets/image/home/screen2/homeiii.png',
                                // ),
                                // SizedBox(width: 5),
                                TeacherCustomText(
                                  txt: 'Apply Now',
                                  fontweight: FontWeight.w400,
                                  fontsize: 12 * SizeConfig.scale,
                                  txtClr: Color(0xff3C493D),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    // TeacherCustomText;
  }
}
