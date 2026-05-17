import 'package:flutter/material.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomdrawer.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomtextwidget.dart';
import 'package:tutor_vista/home/student/home/screen/custombottomsheet.dart';
import 'package:tutor_vista/home/student/home/screen/homei.dart';
import 'package:tutor_vista/home/student/home/screen/homev.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class HomeScreenIV extends StatelessWidget {
  const HomeScreenIV({super.key});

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
              padding: EdgeInsets.only(left: 15, top: 5, right: 5, bottom: 5),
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
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HomeScreenI()),
              );
            },
            child: Icon(Icons.home),
          ),
          SizedBox(width: 20 * SizeConfig.scale),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20 * SizeConfig.scale,
            right: 20 * SizeConfig.scale,
          ),
          child: Column(
            children: [
              SizedBox(height: 10 * SizeConfig.scale),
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
                    borderRadius: BorderRadius.circular(25 * SizeConfig.scale),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25 * SizeConfig.scale),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25 * SizeConfig.scale),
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
                          return ButtomSheetWidget();
                        },
                      );
                    },
                    child: Icon(Icons.filter_alt_outlined),
                  ),
                  StudentCustomTextWidget(
                    txt: 'Filter',
                    fontweight: FontWeight.w700,
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Colors.black,
                  ),
                  Spacer(),
                  StudentCustomTextWidget(
                    txt: 'Clear',
                    fontweight: FontWeight.w400,
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Colors.black,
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
                  elevation: 1 * SizeConfig.scale,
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

  void openBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 200 * SizeConfig.scale,
          child: Center(child: Text("Simple Bottom Sheet")),
        );
      },
    );
  }
}
