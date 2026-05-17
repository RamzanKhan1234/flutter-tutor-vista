import 'package:flutter/material.dart';
import 'package:tutor_vista/auth/login/screen/logini.dart';
import 'package:tutor_vista/onboard/customwidgets/obcustext.dart';
import 'package:tutor_vista/onboard/customwidgets/obcustombuttons.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class OnboardScreenII extends StatelessWidget {
  final PageController? controller;
  const OnboardScreenII({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Container(
      // height: double.infinity,
      width: double.infinity,
      color: Color(0xFFFFFFFF),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 5 * SizeConfig.scale),
            OnBoardCustomButton(
              txt: 'Teacher',
              wth: 70 * SizeConfig.scale,
              ght: 25 * SizeConfig.scale,
              borderradiou: 10 * SizeConfig.scale,
              color: Colors.black,
              txtclr: Colors.white,
            ),
            // SizedBox(height: 20),
            OnboardCustomText(
              txt: 'Kickstart',
              fontsize: 54 * SizeConfig.scale,
              fontweight: FontWeight.w700,
            ),
            OnboardCustomText(
              txt: ' Tutoring Today!',
              fontsize: 29 * SizeConfig.scale,
              fontweight: FontWeight.w400,
            ),
            SizedBox(height: 12 * SizeConfig.scale),
            OnboardCustomText(
              txt: ' Find tutoring jobs with Tutor World.',
              fontsize: 12 * SizeConfig.scale,
              fontweight: FontWeight.w400,
            ),
            SizedBox(height: 3 * SizeConfig.scale),
            OnboardCustomText(
              txt: 'Connect online and start teaching today!',
              fontsize: 12 * SizeConfig.scale,
              fontweight: FontWeight.w400,
            ),
            SizedBox(height: 23 * SizeConfig.scale),

            Container(
              height: 507 * SizeConfig.scale,
              width: double.infinity,
              child: Stack(
                children: [
                  Image.asset(
                    'assets/image/onboard/onbarding_bg_2.png',
                    height: double.infinity,
                    width: double.infinity,

                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    bottom: 50 * SizeConfig.scale,
                    left: 50 * SizeConfig.scale,
                    // height: 20,
                    // width: 20,
                    child: InkWell(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => LoginScreen()),
                        );
                      },
                      child: OnBoardCustomButton(
                        wth: 77 * SizeConfig.scale,
                        ght: 45 * SizeConfig.scale,
                        color: Color(0xffD9D9D9),
                        txt: 'Skip',
                        // txtclr: ,
                        borderradiou: 7 * SizeConfig.scale,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 50 * SizeConfig.scale,
                    left: 135 * SizeConfig.scale,
                    // height: 20,
                    // width: 20,
                    child: InkWell(
                      onTap: () {
                        if (controller != null) {
                          controller!.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
                        }
                      },
                      child: OnBoardCustomButton(
                        wth: 213 * SizeConfig.scale,
                        ght: 45 * SizeConfig.scale,
                        color: Color(0xffb3c493d),
                        txt: 'Next',
                        txtclr: Color(0xff1ffffff),
                        borderradiou: 7 * SizeConfig.scale,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
