import 'package:flutter/material.dart';
import 'package:tutor_vista/auth/login/screen/logini.dart';
import 'package:tutor_vista/home/teacher/customwidget/teacgercustombutton.dart';
import 'package:tutor_vista/home/teacher/customwidget/teachercustomtext.dart';
import 'package:tutor_vista/home/teacher/home/screen/teacherhomescreenii.dart';

class TeacherCustomDrawer extends StatelessWidget {
  const TeacherCustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.sizeOf(context).width * 0.7,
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
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.1),
          Image.asset('assets/image/drawer/draweri.png'),
          SizedBox(),
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.04),

          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(width: 30),
                    Image.asset('assets/image/home/screen1/homei.png'),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TeacherCustomText(
                          fontsize: 16,
                          fontweight: FontWeight.w700,
                          txt: 'Emma',
                          // txtClr: ,
                        ),
                        TeacherCustomText(
                          fontsize: 12,
                          fontweight: FontWeight.w400,
                          txt: 'Parent/Student',
                          txtClr: Color(0xff788279),
                        ),
                      ],
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    height: 1,
                    width: double.infinity,
                    color: Color(0xffC8D4C9),
                  ),
                ),
                // 🔹 Menu Items
                ListTile(
                  dense: true,
                  visualDensity: VisualDensity(vertical: -4),
                  leading: Image.asset('assets/image/drawer/drawerii.png'),
                  title: Text("My Jobs"),
                  onTap: () {
                    // Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => TeacherHomeScreenII()),
                    );
                  },
                ),

                ListTile(
                  visualDensity: VisualDensity(vertical: -4),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/draweriii.png'),
                  title: Text("Listed Jobs"),
                  onTap: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (_) => HomeScreenIV()),
                    // );
                  },
                ),

                ListTile(
                  visualDensity: VisualDensity(vertical: -4),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/draweriv.png'),
                  title: Text("Messages"),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                ListTile(
                  visualDensity: VisualDensity(vertical: -4),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/drawerv.png'),
                  title: Text("Wallet"),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  visualDensity: VisualDensity(vertical: -4),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/drawervi.png'),
                  title: Text("Settings"),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  visualDensity: VisualDensity(vertical: -4),
                  dense: true,
                  leading: Image.asset('assets/image/drawer/drawervii.png'),
                  title: Text("Privacy Policy"),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    height: 1,
                    width: double.infinity,
                    color: Color(0xffC8D4C9),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      TeacherCustomText(
                        fontsize: 14,
                        fontweight: FontWeight.w800,
                        txt: 'Help Us Improve!',
                        // txtClr: ,
                      ),
                      SizedBox(height: 5),
                      TeacherCustomText(
                        fontsize: 12,
                        fontweight: FontWeight.w400,
                        txt: 'We d love to hear your thoughts',
                        txtClr: Color(0xff788279),
                      ),
                      TeacherCustomText(
                        fontsize: 12,
                        fontweight: FontWeight.w400,
                        txt: 'on your experience',
                        txtClr: Color(0xff788279),
                      ),

                      Image.asset('assets/image/drawer/drawerviii.png'),

                      TeacherCustomButton(
                        wth: MediaQuery.sizeOf(context).width * 0.5,
                        ght: 50,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xffF54951),
                        txt: 'Send Feedback',
                        txtclr: Colors.white,
                      ),

                      // Spacer(),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.05,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        // crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.logout,
                            size: 30,
                            color: Color(0xff788279),
                          ),
                          SizedBox(width: 5),
                          InkWell(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LoginScreen(),
                                ),
                              );
                            },
                            child: TeacherCustomText(
                              fontsize: 14,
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
