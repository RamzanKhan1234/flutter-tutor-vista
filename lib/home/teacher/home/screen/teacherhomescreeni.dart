import 'package:flutter/material.dart';
import 'package:tutor_vista/home/teacher/customwidget/teachercustomdrawer.dart';
import 'package:tutor_vista/home/teacher/customwidget/teachercustomtext.dart';
import 'package:tutor_vista/home/teacher/home/screen/teachercustombottomsheet.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class TeacherHomeScreenI extends StatelessWidget {
  const TeacherHomeScreenI({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      drawer: TeacherCustomDrawer(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => GestureDetector(
            onTap: () {
              Scaffold.of(context).openDrawer();
            },
            child: Padding(
              padding: EdgeInsets.all(8 * SizeConfig.scale),
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/image/appbar/appbari.png'),
              ),
            ),
          ),
        ),
        actions: [
          // Drawer(child: Teachercustombottomsheet()),
          // CircleAvatar(
          //   backgroundImage: AssetImage('assets/image/appbar/appbari.png'),
          // ),
          // TeacherCustomDrawer(),
          SizedBox(width: 10 * SizeConfig.scale),
          Image.asset('assets/image/appbar/appbarii.png'),
          SizedBox(width: 120 * SizeConfig.scale),
          Image.asset('assets/image/appbar/appbariii.png'),
          SizedBox(width: 10 * SizeConfig.scale),
          Image.asset('assets/image/appbar/appbariv.png'),
          SizedBox(width: 15 * SizeConfig.scale),
        ],
        // elevation: 0,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(5 * SizeConfig.scale),
          child: Material(
            elevation: 3,
            child: Container(
              height: 2 * SizeConfig.scale,
              color: Colors.grey.shade300,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 20 * SizeConfig.scale,
          right: 20 * SizeConfig.scale,
        ),
        child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 30 * SizeConfig.scale),
                Image.asset('assets/image/home/screen1/homei.png'),
                SizedBox(height: 10 * SizeConfig.scale),
                TeacherCustomText(
                  txt: 'Hello! Emma',
                  fontweight: FontWeight.w700,
                  fontsize: 16 * SizeConfig.scale,
                ),
                TeacherCustomText(
                  txt: 'Learn more, Teach more, Be more',
                  fontweight: FontWeight.w400,
                  fontsize: 12 * SizeConfig.scale,
                ),
                // SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                SizedBox(height: 20 * SizeConfig.scale),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Search",
                    filled: true,
                    fillColor: Color(0xffF0F0F0), // 👈 grey background
                    // Left padding + text styling
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 12 * SizeConfig.scale,
                      horizontal: 16 * SizeConfig.scale,
                    ),
                    // Right side icon
                    suffixIcon: Icon(Icons.search),
                    // Border remove / rounded
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        25 * SizeConfig.scale,
                      ),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        25 * SizeConfig.scale,
                      ),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        25 * SizeConfig.scale,
                      ),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 10 * SizeConfig.scale),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (context) {
                            return Teachercustombottomsheet();
                          },
                        );
                      },
                      child: Icon(Icons.filter_alt_outlined),
                    ),
                    TeacherCustomText(
                      txt: 'Filter',
                      fontweight: FontWeight.w700,
                      fontsize: 12 * SizeConfig.scale,
                      txtClr: Colors.black,
                    ),
                    Spacer(),
                    TeacherCustomText(
                      txt: 'Clear',
                      fontweight: FontWeight.w400,
                      fontsize: 12 * SizeConfig.scale,
                      txtClr: Colors.black,
                    ),
                  ],
                ),
                SizedBox(height: 20 * SizeConfig.scale),
                Container(
                  height: 1 * SizeConfig.scale,
                  width: double.infinity,
                  color: Color(0xffC8D4C9),
                ),
                SizedBox(height: 30 * SizeConfig.scale),
                TeacherCustomText(
                  txt: 'No requirements posted yet',
                  fontweight: FontWeight.w400,
                  fontsize: 12 * SizeConfig.scale,
                  txtClr: Color(0xff788279),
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
                                Spacer(),
                                Image.asset(
                                  'assets/image/home/screen2/homei.png',
                                ),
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
      ),
    );
  }
}
