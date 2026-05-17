import 'package:flutter/material.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustombutton.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomdrawer.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomtextwidget.dart';
import 'package:tutor_vista/home/student/home/screen/homeiii.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class HomeScreenI extends StatefulWidget {
  const HomeScreenI({super.key});

  @override
  State<HomeScreenI> createState() => _HomeScreenIState();
}

class _HomeScreenIState extends State<HomeScreenI> {
  List<int> items = [];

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
                right: 5 * SizeConfig.scale,
                top: 5 * SizeConfig.scale,
                bottom: 5 * SizeConfig.scale,
              ),
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/image/appbar/appbari.png'),
              ),
            ),
          ),
        ),
        actions: [
          Image.asset('assets/image/appbar/appbarii.png'),
          SizedBox(width: 125 * SizeConfig.scale),
          Image.asset('assets/image/appbar/appbariii.png'),
          SizedBox(width: 5 * SizeConfig.scale),
          Image.asset('assets/image/appbar/appbariv.png'),
          SizedBox(width: 10 * SizeConfig.scale),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(5),
          child: Material(
            elevation: 3,
            child: Container(
              height: 2 * SizeConfig.scale,
              color: Colors.grey.shade300,
            ),
          ),
        ),
      ),

      body: Container(
        height: double.infinity,
        width: double.infinity,
        // color: Colors.black,
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20 * SizeConfig.scale,
            right: 20 * SizeConfig.scale,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // SizedBox(height: MediaQuery.sizeOf(context).height * 0.04),
              SizedBox(height: 30 * SizeConfig.scale),
              Image.asset('assets/image/home/screen1/homei.png'),

              SizedBox(height: 10 * SizeConfig.scale),

              StudentCustomTextWidget(
                txt: 'Hello! Emma',
                fontweight: FontWeight.w700,
                fontsize: 16 * SizeConfig.scale,
              ),

              StudentCustomTextWidget(
                txt: 'Learn more, Teach more, Be more',
                fontweight: FontWeight.w400,
                fontsize: 12 * SizeConfig.scale,
              ),

              SizedBox(height: 20 * SizeConfig.scale),

              Container(
                height: 160 * SizeConfig.scale,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xffE7FAE8),
                  borderRadius: BorderRadius.circular(20 * SizeConfig.scale),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 25 * SizeConfig.scale,
                      left: 15 * SizeConfig.scale,
                      child: Image.asset(
                        'assets/image/home/screen1/homeii.png',
                      ),
                    ),
                    Positioned(
                      top: 17 * SizeConfig.scale,
                      left: 95 * SizeConfig.scale,
                      child: SizedBox(
                        width: 220 * SizeConfig.scale,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StudentCustomTextWidget(
                              txt: 'Hello! Emma',
                              fontweight: FontWeight.w700,
                              fontsize: 16 * SizeConfig.scale,
                            ),
                            StudentCustomTextWidget(
                              txt:
                                  'Post a requirement and well connect you to qualified tutors.',
                              fontweight: FontWeight.w400,
                              fontsize: 12 * SizeConfig.scale,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 95 * SizeConfig.scale,
                      left: 150 * SizeConfig.scale,
                      child: Material(
                        elevation: 1,
                        borderRadius: BorderRadius.circular(
                          25 * SizeConfig.scale,
                        ),
                        child: StudentCustomButtonWidget(
                          wth: 150 * SizeConfig.scale,
                          ght: 40 * SizeConfig.scale,
                          color: Colors.white,
                          borderradiou: 25 * SizeConfig.scale,
                          txt: 'Post Requirment',
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10 * SizeConfig.scale),

              Container(
                height: 1,
                width: double.infinity,
                color: Color(0xffC8D4C9),
              ),

              SizedBox(height: 10 * SizeConfig.scale),

              // 🔥 MAIN LOGIC
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: StudentCustomTextWidget(
                          txt: 'No requirements posted yet',
                          fontweight: FontWeight.w400,
                          fontsize: 12 * SizeConfig.scale,
                          txtClr: Color(0xff788279),
                        ),
                      )
                    : ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: 15 * SizeConfig.scale,
                            ),
                            child: cardwidget(),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            items.add(1);
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }

  // 🔥 CARD UI
  // Widget buildCard(BuildContext context) {
  //   return Container(
  //     height: MediaQuery.sizeOf(context).height * 0.15,
  //     width: double.infinity,
  //     decoration: BoxDecoration(
  //       color: Color(0xffF2F2F2),
  //       borderRadius: BorderRadius.circular(20),
  //     ),
  //     child: Center(
  //       child: StudentCustomTextWidget(
  //         txt: 'Requirement Added',
  //         fontweight: FontWeight.w700,
  //         fontsize: 14,
  //         txtClr: Colors.black,
  //       ),
  //     ),
  //   );
  // }

  Widget cardwidget() {
    return Container(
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
                    StudentCustomTextWidget(
                      txt: 'Online Subject tutor required in -',
                      fontweight: FontWeight.w700,
                      fontsize: 14 * SizeConfig.scale,
                      txtClr: Colors.black,
                    ),
                    Spacer(),
                    Image.asset('assets/image/home/screen2/homei.png'),
                  ],
                ),
                StudentCustomTextWidget(
                  txt: 'Johar Town, Lahore',
                  fontweight: FontWeight.w700,
                  fontsize: 14 * SizeConfig.scale,
                  txtClr: Colors.black,
                ),
                SizedBox(height: 10),

                Row(
                  children: [
                    StudentCustomTextWidget(
                      txt: 'Posted Date:',
                      fontweight: FontWeight.w400,
                      fontsize: 10 * SizeConfig.scale,
                      txtClr: Color(0xff5A5A5A),
                    ),
                    SizedBox(width: 8),
                    StudentCustomTextWidget(
                      txt: '06 Feb, 2025',
                      fontweight: FontWeight.w700,
                      fontsize: 10 * SizeConfig.scale,
                      txtClr: Color(0xff5A5A5A),
                    ),
                    SizedBox(width: 20 * SizeConfig.scale),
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on),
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
          Spacer(),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 45 * SizeConfig.scale,
                  // width: ,
                  decoration: BoxDecoration(
                    color: Color(0xff3C493D),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20 * SizeConfig.scale),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/image/home/screen2/homeii.png'),
                      SizedBox(width: 5 * SizeConfig.scale),

                      StudentCustomTextWidget(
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
                  height: 45 * SizeConfig.scale,
                  // width: MediaQuery.sizeOf(context).width * 0.44,
                  decoration: BoxDecoration(
                    color: Color(0xffC8D4C9),
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(20 * SizeConfig.scale),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/image/home/screen2/homeiii.png'),
                      SizedBox(width: 5 * SizeConfig.scale),

                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => HomeScreenIII()),
                          );
                        },
                        child: StudentCustomTextWidget(
                          txt: 'Suggested Tutor',
                          fontweight: FontWeight.w400,
                          fontsize: 12 * SizeConfig.scale,
                          txtClr: Color(0xff3C493D),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
