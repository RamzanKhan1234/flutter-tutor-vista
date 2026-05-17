import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:tutor_vista/auth/customwidgets/authcustombutton.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextwidget.dart';
import 'package:tutor_vista/auth/forgetpassword/screen/forgetiii.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class ForgetScreenII extends StatelessWidget {
  const ForgetScreenII({super.key});

  @override
  Widget build(BuildContext context) {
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

                // SizedBox(height: MediaQuery.sizeOf(context).height * 0.1),
                Pinput(
                  length: 4, // 👈 OTP length
                  onCompleted: (pin) {
                    print(pin); // 👈 OTP value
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ForgetScreenIII()),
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
