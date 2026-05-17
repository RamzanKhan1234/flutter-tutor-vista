import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:tutor_vista/auth/customwidgets/authcustombutton.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextwidget.dart';
import 'package:tutor_vista/auth/login/screen/logini.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class SignUPScreenIII extends StatelessWidget {
  const SignUPScreenIII({super.key});

  @override
  Widget build(BuildContext context) {
    // String enteredPin = '1234'; // ✅ OTP store
    SizeConfig.init(context);
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Color(0xffFFFFFF),
        // color: Colors.black,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20 * SizeConfig.scale,
            right: 20 * SizeConfig.scale,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 100 * SizeConfig.scale),
                AuthCustomText(
                  txt: 'Enter confirmation code',
                  fontsize: 16 * SizeConfig.scale,
                  txtClr: Color(0xff1D221E),
                  fontweight: FontWeight.w800,
                ),
                SizedBox(height: 5 * SizeConfig.scale),
                AuthCustomText(
                  txt: 'A 4-digit code was sent to',
                  fontsize: 12 * SizeConfig.scale,
                  txtClr: Color(0xff788279),
                  fontweight: FontWeight.w400,
                ),
                AuthCustomText(
                  txt: 'lucasscott3@email.com',
                  fontsize: 12 * SizeConfig.scale,
                  txtClr: Color(0xff788279),
                  fontweight: FontWeight.w400,
                ),

                SizedBox(height: 100 * SizeConfig.scale),

                Pinput(
                  length: 4,
                  onCompleted: (pin) {
                    // enteredPin = pin; // ✅ save pin
                  },
                ),

                SizedBox(height: 100 * SizeConfig.scale),

                Authcustombutton(
                  ght: 60 * SizeConfig.scale,
                  wth: double.infinity,
                  color: Colors.white,
                  txt: 'Resend Code',
                  txtclr: Colors.black,
                ),
                SizedBox(height: 10 * SizeConfig.scale),

                InkWell(
                  onTap: () {
                    // ✅ validation add
                    // if (enteredPin == '1234') {
                    showCustomDialog(context);
                    // } else {
                    // ScaffoldMessenger.of(
                    //   context,
                    // ).showSnackBar(SnackBar(content: Text('Invalid code')));
                    // }
                  },
                  child: Authcustombutton(
                    ght: 45 * SizeConfig.scale,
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

void showCustomDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20 * SizeConfig.scale),
        ),
        child: Padding(
          padding: EdgeInsets.all(20 * SizeConfig.scale),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AuthCustomText(
                  txt: 'Welcome!',
                  fontsize: 16 * SizeConfig.scale,
                  txtClr: Color(0xff1D221E),
                  fontweight: FontWeight.w800,
                ),
                SizedBox(height: 15 * SizeConfig.scale),
                AuthCustomText(
                  txt: 'Your account is active.',
                  fontsize: 12 * SizeConfig.scale,
                  txtClr: Color(0xff788279),
                  fontweight: FontWeight.w400,
                ),
                AuthCustomText(
                  txt: 'Ready to connect and grow? Let’s go!',
                  fontsize: 12 * SizeConfig.scale,
                  txtClr: Color(0xff788279),
                  fontweight: FontWeight.w400,
                ),
                SizedBox(height: 15 * SizeConfig.scale),
                Image.asset('assets/image/signup/signupiv.png'),
                SizedBox(height: 15 * SizeConfig.scale),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LoginScreen()),
                    );
                  },
                  child: Authcustombutton(
                    ght: 45 * SizeConfig.scale,
                    wth: 170 * SizeConfig.scale,
                    color: Color(0xff3C493D),
                    txt: 'Begin',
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
