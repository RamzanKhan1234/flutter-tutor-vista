import 'package:flutter/material.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomtextwidget.dart';
import 'package:tutor_vista/home/student/home/screen/homev.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class HomeScreenIII extends StatelessWidget {
  const HomeScreenIII({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          StudentCustomTextWidget(
            fontweight: FontWeight.w500,
            fontsize: 18 * SizeConfig.scale,
            txt: 'My Posts',
          ),
          SizedBox(width: 80 * SizeConfig.scale),

          Image.asset('assets/image/home/screen3/homei.png'),
          SizedBox(width: 10 * SizeConfig.scale),
          Container(
            height: 30 * SizeConfig.scale,
            width: 110 * SizeConfig.scale,
            decoration: BoxDecoration(
              color: Color(0xff3C493D),
              borderRadius: BorderRadius.circular(20 * SizeConfig.scale),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset('assets/image/home/screen2/homeii.png'),
                SizedBox(width: 7 * SizeConfig.scale),

                StudentCustomTextWidget(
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
      body: Container(
        color: Colors.white,
        // color: Colors.black,
        height: double.infinity,
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20 * SizeConfig.scale,
            right: 20 * SizeConfig.scale,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10 * SizeConfig.scale),
              StudentCustomTextWidget(
                txt: 'Online Subject tutor required in -',
                fontweight: FontWeight.w700,
                fontsize: 14 * SizeConfig.scale,
                txtClr: Colors.black,
              ),
              StudentCustomTextWidget(
                txt: 'Johar Town, Lahore',
                fontweight: FontWeight.w700,
                fontsize: 14 * SizeConfig.scale,
                txtClr: Colors.black,
              ),
              SizedBox(height: 15 * SizeConfig.scale),
              Row(
                children: [
                  StudentCustomTextWidget(
                    txt: 'Posted Date:',
                    fontweight: FontWeight.w400,
                    fontsize: 10 * SizeConfig.scale,
                    txtClr: Color(0xff5A5A5A),
                  ),
                  SizedBox(width: 8 * SizeConfig.scale),
                  StudentCustomTextWidget(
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
                  StudentCustomTextWidget(
                    txt: 'Status:',
                    fontweight: FontWeight.w400,
                    fontsize: 10 * SizeConfig.scale,
                    txtClr: Color(0xff5A5A5A),
                  ),
                  SizedBox(width: 8 * SizeConfig.scale),
                  StudentCustomTextWidget(
                    txt: 'Active',
                    fontweight: FontWeight.w700,
                    fontsize: 10 * SizeConfig.scale,
                    txtClr: Color(0xff5A5A5A),
                  ),
                ],
              ),
              SizedBox(height: 5 * SizeConfig.scale),
              StudentCustomTextWidget(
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
                  StudentCustomTextWidget(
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
                  SizedBox(width: 5 * SizeConfig.scale),
                  Image.asset('assets/image/home/screen2/homeiii.png'),
                  SizedBox(width: 5 * SizeConfig.scale),
                  StudentCustomTextWidget(
                    txt: 'Suggested Tutor',
                    fontweight: FontWeight.w400,
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff3C493D),
                  ),
                ],
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => HomeScreenv()),
                  );
                },
                child: Card(
                  elevation: 1,
                  child: Container(
                    height: 200 * SizeConfig.scale,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(
                        15 * SizeConfig.scale,
                      ),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 15 * SizeConfig.scale,
                          top: 15 * SizeConfig.scale,
                          right: 15 * SizeConfig.scale,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                StudentCustomTextWidget(
                                  txt: 'Muhammad Sami',
                                  fontweight: FontWeight.w700,
                                  fontsize: 14 * SizeConfig.scale,
                                  txtClr: Colors.black,
                                ),
                                Spacer(),
                                Image.asset(
                                  'assets/image/home/screen3/homeiv.png',
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  width: 70 * SizeConfig.scale,
                                  height: 25 * SizeConfig.scale,
                                  decoration: BoxDecoration(
                                    color: Color(0xffFFD2D2),
                                    borderRadius: BorderRadius.circular(
                                      15 * SizeConfig.scale,
                                    ),
                                  ),
                                  child: Center(
                                    child: StudentCustomTextWidget(
                                      txt: 'English',
                                      fontweight: FontWeight.w400,
                                      fontsize: 10 * SizeConfig.scale,
                                      txtClr: Colors.black,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 5 * SizeConfig.scale),
                                Container(
                                  width: 60 * SizeConfig.scale,
                                  height: 25 * SizeConfig.scale,
                                  decoration: BoxDecoration(
                                    color: Color(0xffFFEED2),
                                    borderRadius: BorderRadius.circular(
                                      15 * SizeConfig.scale,
                                    ),
                                  ),
                                  child: Center(
                                    child: StudentCustomTextWidget(
                                      txt: 'Mathe',
                                      fontweight: FontWeight.w400,
                                      fontsize: 10 * SizeConfig.scale,
                                      txtClr: Colors.black,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 5 * SizeConfig.scale),
                                Container(
                                  width: 70 * SizeConfig.scale,
                                  height: 25 * SizeConfig.scale,
                                  decoration: BoxDecoration(
                                    color: Color(0xffD2E9FF),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Center(
                                    child: StudentCustomTextWidget(
                                      txt: 'Physics',
                                      fontweight: FontWeight.w400,
                                      fontsize: 10 * SizeConfig.scale,
                                      txtClr: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10 * SizeConfig.scale),
                            Row(
                              children: [
                                // Icon(Icons.location_on),
                                Image.asset(
                                  'assets/image/home/screen3/homev.png',
                                ),
                                SizedBox(width: 10 * SizeConfig.scale),
                                StudentCustomTextWidget(
                                  txt: 'Experience:  ',
                                  fontweight: FontWeight.w700,
                                  fontsize: 12 * SizeConfig.scale,
                                  txtClr: Color(0xff5A5A5A),
                                ),
                                SizedBox(width: 5 * SizeConfig.scale),
                                StudentCustomTextWidget(
                                  txt: '1 year & 6 months',
                                  fontweight: FontWeight.w400,
                                  fontsize: 12 * SizeConfig.scale,
                                  txtClr: Color(0xff5A5A5A),
                                ),
                              ],
                            ),
                            SizedBox(height: 10 * SizeConfig.scale),
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 18 * SizeConfig.scale,
                                ),
                                SizedBox(width: 5 * SizeConfig.scale),
                                StudentCustomTextWidget(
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
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
