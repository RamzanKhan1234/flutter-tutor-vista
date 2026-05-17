import 'package:flutter/material.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustombutton.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomdrawer.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomtextwidget.dart';
import 'package:tutor_vista/home/student/home/screen/homei.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class HomeScreenv extends StatelessWidget {
  const HomeScreenv({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => GestureDetector(
            onTap: () {
              Scaffold.of(context).openDrawer();
            },
            child: Padding(
              padding: EdgeInsets.only(
                left: 15 * SizeConfig.scale,
                top: 5 * SizeConfig.scale,
                right: 5 * SizeConfig.scale,
                bottom: 5 * SizeConfig.scale,
              ),
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/image/appbar/appbari.png'),
              ),
            ),
          ),
        ),
        actions: [
          // SizedBox(width: MediaQuery.sizeOf(context).width * 0.04),
          // Image.asset('assets/image/home/screen4/homei.png'),
          // SizedBox(width: MediaQuery.sizeOf(context).width * 0.04),
          StudentCustomTextWidget(
            txt: 'Tutors',
            fontweight: FontWeight.w500,
            fontsize: 18,
            txtClr: Color(0xff5A5A5A),
          ),
          SizedBox(width: 200 * SizeConfig.scale),
          InkWell(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomeScreenI()),
              );
            },
            child: Icon(Icons.home),
          ),
          SizedBox(width: 22 * SizeConfig.scale),
        ],
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.only(
            left: 15 * SizeConfig.scale,
            right: 15 * SizeConfig.scale,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10 * SizeConfig.scale),
              Image.asset('assets/image/home/screen5/homei.png'),
              SizedBox(height: 10 * SizeConfig.scale),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StudentCustomButtonWidget(
                    ght: 35 * SizeConfig.scale,
                    wth: 120 * SizeConfig.scale,
                    txt: 'Hire me!',
                    txtclr: Colors.white,
                    color: Colors.black,
                    borderradiou: 20 * SizeConfig.scale,
                  ),
                ],
              ),

              SizedBox(height: 15 * SizeConfig.scale),

              StudentCustomTextWidget(
                txt: 'Name:',
                fontweight: FontWeight.w400,
                fontsize: 12 * SizeConfig.scale,
                txtClr: Colors.black,
              ),

              // SizedBox(height: 15),
              StudentCustomTextWidget(
                txt: 'Muhammad Sami',
                fontweight: FontWeight.w700,
                fontsize: 18 * SizeConfig.scale,
                txtClr: Colors.black,
              ),

              SizedBox(height: 15 * SizeConfig.scale),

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
                      borderRadius: BorderRadius.circular(
                        15 * SizeConfig.scale,
                      ),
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
              SizedBox(height: 20 * SizeConfig.scale),
              StudentCustomTextWidget(
                txt: 'Experience:',
                fontweight: FontWeight.w700,
                fontsize: 12 * SizeConfig.scale,
                txtClr: Colors.black,
              ),
              SizedBox(height: 5 * SizeConfig.scale),
              StudentCustomTextWidget(
                txt:
                    'Experienced educator with 1 year and 6 months of teaching English, Math, and Physics, dedicated to making complex concepts easy and engaging for students.',
                fontweight: FontWeight.w400,
                fontsize: 12 * SizeConfig.scale,
                txtClr: Color(0xff5A5A5A),
              ),
              SizedBox(height: 10 * SizeConfig.scale),
              StudentCustomTextWidget(
                txt: 'About me:',
                fontweight: FontWeight.w700,
                fontsize: 12 * SizeConfig.scale,
                txtClr: Colors.black,
              ),
              // SizedBox(height: 10),
              StudentCustomTextWidget(
                txt:
                    '''A dedicated and results-driven educator with over 1 year and 6 months of hands-on teaching experience in English, Math, and Physics. Known for his clear communication and student-centered approach, he strives to create a learning environment where students feel motivated, confident, and curious. His strong subject knowledge combined with a friendly and approachable style helps students grasp challenging concepts with ease. Whether it's improving language skills or mastering core scientific and mathematical principles, Muhammad Sami is committed to guiding learners toward academic excellence.''',
                fontweight: FontWeight.w400,
                fontsize: 12 * SizeConfig.scale,
                txtClr: Color(0xff5A5A5A),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
