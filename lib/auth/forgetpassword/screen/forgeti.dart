import 'package:flutter/material.dart';
import 'package:tutor_vista/auth/customwidgets/authcustombutton.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextformfeild.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextwidget.dart';
import 'package:tutor_vista/auth/forgetpassword/screen/forgetii.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class ForgetScreenI extends StatelessWidget {
  const ForgetScreenI({super.key});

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

                // SizedBox(height: 5 * SizeConfig.scale),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: AuthCustomText(
                    txt: 'Forgot password',
                    fontsize: 16 * SizeConfig.scale,
                    txtClr: Color(0xff1D221E),
                    fontweight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 5 * SizeConfig.scale),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Row(
                    children: [
                      AuthCustomText(
                        txt: 'Not a member?',
                        fontsize: 12 * SizeConfig.scale,
                        txtClr: Color(0xff788279),
                        fontweight: FontWeight.w400,
                      ),
                      AuthCustomText(
                        txt: 'Register now.',
                        fontsize: 12 * SizeConfig.scale,
                        txtClr: Colors.black,
                        fontweight: FontWeight.w700,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20 * SizeConfig.scale),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: AuthCustomText(
                    txt: 'Recover Now',
                    fontsize: 24 * SizeConfig.scale,
                    txtClr: Color(0xff1D221E),
                    fontweight: FontWeight.w800,
                  ),
                ),
                // SizedBox(height: 5),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: AuthCustomText(
                    txt: 'Please add your email or phone.',
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff71727A),
                    fontweight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 20 * SizeConfig.scale),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: AuthCustomText(
                    txt: 'Email Address',
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff373D38),
                    fontweight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5 * SizeConfig.scale),
                AuthCustomTextFormField(hintText: 'name@email.com'),
                SizedBox(height: 10 * SizeConfig.scale),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 1 * SizeConfig.scale,
                      width: 144 * SizeConfig.scale,
                      color: Color(0xffC8D4C9),
                    ),
                    SizedBox(width: 10 * SizeConfig.scale),
                    AuthCustomText(
                      txt: 'or',
                      fontsize: 12 * SizeConfig.scale,
                      txtClr: Color(0xffC8D4C9),
                      fontweight: FontWeight.w700,
                    ),
                    SizedBox(width: 10 * SizeConfig.scale),
                    Container(
                      height: 1,
                      width: 144 * SizeConfig.scale,
                      color: Color(0xffC8D4C9),
                    ),
                  ],
                ),
                SizedBox(height: 10 * SizeConfig.scale),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: AuthCustomText(
                    txt: 'Phone Number',
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff373D38),
                    fontweight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5 * SizeConfig.scale),
                AuthCustomTextFormField(hintText: '+92'),
                SizedBox(height: 40 * SizeConfig.scale),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ForgetScreenII()),
                    );
                  },
                  child: Authcustombutton(
                    ght: 60 * SizeConfig.scale,
                    wth: double.infinity,
                    color: Color(0xff3C493D),
                    txt: 'Continue',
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
