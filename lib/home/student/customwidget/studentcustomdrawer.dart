import 'package:flutter/material.dart';
import 'package:tutor_vista/auth/login/screen/logini.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustombutton.dart';
import 'package:tutor_vista/home/student/customwidget/studentcustomtextwidget.dart';
import 'package:tutor_vista/home/student/home/screen/homeiii.dart';
import 'package:tutor_vista/home/student/home/screen/homeiv.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Drawer(
      width: 270 * SizeConfig.scale,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Column(
        children: [
          // 🔹 Header
          // UserAccountsDrawerHeader(
          //   decoration: BoxDecoration(color: Colors.white,image: ),

          //   accountName: Text("Ramzan Khan"),
          //   accountEmail: Text("ramzan@email.com"),
          //   currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
          // ),
          SizedBox(height: 80 * SizeConfig.scale),
          Image.asset('assets/image/drawer/draweri.png'),
          SizedBox(),
          SizedBox(height: 30 * SizeConfig.scale),

          Padding(
            padding: EdgeInsets.only(left: 10 * SizeConfig.scale),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(width: 30 * SizeConfig.scale),
                    Image.asset('assets/image/home/screen1/homei.png'),
                    SizedBox(width: 10 * SizeConfig.scale),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StudentCustomTextWidget(
                          fontsize: 16 * SizeConfig.scale,
                          fontweight: FontWeight.w700,
                          txt: 'Emma',
                          // txtClr: ,
                        ),
                        StudentCustomTextWidget(
                          fontsize: 12 * SizeConfig.scale,
                          fontweight: FontWeight.w400,
                          txt: 'Parent/Student',
                          txtClr: Color(0xff788279),
                        ),
                      ],
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.all(10 * SizeConfig.scale),
                  child: Container(
                    height: 1 * SizeConfig.scale,
                    width: double.infinity,
                    color: Color(0xffC8D4C9),
                  ),
                ),
                // 🔹 Menu Items
                ListTile(
                  dense: true,
                  visualDensity: VisualDensity(vertical: -4 * SizeConfig.scale),
                  leading: Image.asset('assets/image/drawer/drawerii.png'),
                  title: Text("My Posts"),
                  onTap: () {
                    // Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => HomeScreenIII()),
                    );
                  },
                ),

                ListTile(
                  visualDensity: VisualDensity(vertical: -4 * SizeConfig.scale),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/draweriii.png'),
                  title: Text("Tutor"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => HomeScreenIV()),
                    );
                  },
                ),

                ListTile(
                  visualDensity: VisualDensity(vertical: -4 * SizeConfig.scale),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/draweriv.png'),
                  title: Text("Messages"),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                ListTile(
                  visualDensity: VisualDensity(vertical: -4 * SizeConfig.scale),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/drawerv.png'),
                  title: Text("Wallet"),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  visualDensity: VisualDensity(vertical: -4 * SizeConfig.scale),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/drawervi.png'),
                  title: Text("Settings"),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  visualDensity: VisualDensity(vertical: -4 * SizeConfig.scale),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/drawervii.png'),
                  title: Text("Privacy Policy"),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                Padding(
                  padding: EdgeInsets.all(10 * SizeConfig.scale),
                  child: Container(
                    height: 1 * SizeConfig.scale,
                    width: double.infinity,
                    color: Color(0xffC8D4C9),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      StudentCustomTextWidget(
                        fontsize: 14 * SizeConfig.scale,
                        fontweight: FontWeight.w800,
                        txt: 'Help Us Improve!',
                        // txtClr: ,
                      ),
                      SizedBox(height: 5 * SizeConfig.scale),
                      StudentCustomTextWidget(
                        fontsize: 12 * SizeConfig.scale,
                        fontweight: FontWeight.w400,
                        txt: 'We d love to hear your thoughts',
                        txtClr: Color(0xff788279),
                      ),
                      StudentCustomTextWidget(
                        fontsize: 12 * SizeConfig.scale,
                        fontweight: FontWeight.w400,
                        txt: 'on your experience',
                        txtClr: Color(0xff788279),
                      ),

                      Image.asset('assets/image/drawer/drawerviii.png'),

                      StudentCustomButtonWidget(
                        wth: 170 * SizeConfig.scale,
                        ght: 50 * SizeConfig.scale,
                        fontSize: 14 * SizeConfig.scale,
                        fontWeight: FontWeight.w600,
                        color: Color(0xffF54951),
                        txt: 'Send Feedback',
                        txtclr: Colors.white,
                      ),

                      // Spacer(),
                      SizedBox(height: 30 * SizeConfig.scale),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        // crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.logout,
                            size: 30 * SizeConfig.scale,
                            color: Color(0xff788279),
                          ),
                          SizedBox(width: 5 * SizeConfig.scale),
                          InkWell(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LoginScreen(),
                                ),
                              );
                            },
                            child: StudentCustomTextWidget(
                              fontsize: 14 * SizeConfig.scale,
                              fontweight: FontWeight.w400,
                              txt: 'Logout',
                              txtClr: Color(0xff788279),
                            ),
                          ),
                        ],
                      ),
                      // SizedBox(height: 15),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
