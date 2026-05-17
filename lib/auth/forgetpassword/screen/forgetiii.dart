import 'package:flutter/material.dart';
import 'package:tutor_vista/auth/customwidgets/authcustombutton.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextformfeild.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextwidget.dart';
import 'package:tutor_vista/home/student/home/screen/homei.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class ForgetScreenIII extends StatelessWidget {
  const ForgetScreenIII({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Color(0xffFFFFFF),
        child: Padding(
          padding: EdgeInsets.only(
            left: 20 * SizeConfig.scale,
            right: 20 * SizeConfig.scale,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 50 * SizeConfig.scale),
                SizedBox(height: 5 * SizeConfig.scale),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: AuthCustomText(
                    txt: 'Change password',
                    fontsize: 16 * SizeConfig.scale,
                    txtClr: Color(0xff1D221E),
                    fontweight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 5 * SizeConfig.scale),
                Align(
                  alignment: Alignment.topLeft,
                  child: AuthCustomText(
                    txt: 'Please type the new password.',
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff788279),
                    fontweight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: 20 * SizeConfig.scale),
                SizedBox(height: 5 * SizeConfig.scale),
                AuthCustomTextFormField(
                  hintText: 'Create Password',
                  labelText: 'Create Password',
                  // controller: passwordcontroller,
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true, // 👈 sirf yahan true
                ),
                SizedBox(height: 5 * SizeConfig.scale),
                AuthCustomTextFormField(
                  hintText: 'Confirm Password',
                  labelText: 'Confirm Password',
                  // controller: passwordcontroller,
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true, // 👈 sirf yahan true
                ),
                SizedBox(height: 15 * SizeConfig.scale),
                Row(
                  children: List.generate(4, (index) {
                    return Expanded(
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 3),
                        height: 6 * SizeConfig.scale,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300, // 👈 sab grey (no logic)
                          borderRadius: BorderRadius.circular(
                            5 * SizeConfig.scale,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 5 * SizeConfig.scale),
                Align(
                  alignment: Alignment.bottomRight,
                  child: AuthCustomText(
                    txt: 'Password strength',
                    fontsize: 10 * SizeConfig.scale,
                    txtClr: Color(0xff3C493D),
                    fontweight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 70 * SizeConfig.scale),
                InkWell(
                  onTap: () {
                    showCustomDialog(context);
                  },
                  child: Authcustombutton(
                    ght: 60 * SizeConfig.scale,
                    wth: double.infinity,
                    color: Color(0xff3C493D),
                    txt: 'Update',
                    txtclr: Colors.white,
                  ),
                ),
                SizedBox(height: 10 * SizeConfig.scale),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void showCustomDialog(BuildContext context) {
  // TextEditingController controller = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            20 * SizeConfig.scale,
          ), // 👈 rounded
        ),
        child: Padding(
          padding: EdgeInsets.all(20 * SizeConfig.scale),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🔹 Title
                AuthCustomText(
                  txt: 'Password Updated!',
                  fontsize: 16 * SizeConfig.scale,
                  txtClr: Color(0xff1D221E),
                  fontweight: FontWeight.w800,
                ),
                SizedBox(height: 15 * SizeConfig.scale),
                AuthCustomText(
                  txt: 'Your password change was successful.',
                  fontsize: 12 * SizeConfig.scale,
                  txtClr: Color(0xff788279),
                  fontweight: FontWeight.w400,
                ),
                AuthCustomText(
                  txt: 'Welcome Back',
                  fontsize: 12 * SizeConfig.scale,
                  txtClr: Color(0xff788279),
                  fontweight: FontWeight.w400,
                ),
                SizedBox(height: 15 * SizeConfig.scale),
                Image.asset('assets/image/forget/forgeti.png'),
                SizedBox(height: 15 * SizeConfig.scale),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => HomeScreenI()),
                    );
                  },
                  child: Authcustombutton(
                    ght: 45 * SizeConfig.scale,
                    wth: 170 * SizeConfig.scale,
                    color: Color(0xff3C493D),
                    txt: 'Login Now',
                    txtclr: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
