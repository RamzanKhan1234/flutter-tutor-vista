import 'package:flutter/material.dart';
import 'package:tutor_vista/auth/login/screen/logini.dart';
import 'package:tutor_vista/onboard/customwidgets/obcustext.dart';
import 'package:tutor_vista/onboard/customwidgets/obcustombuttons.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class OnBoardScreenIII extends StatelessWidget {
  final PageController? controller;

  const OnBoardScreenIII({super.key, this.controller});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Container(
      width: double.infinity,
      color: Color(0xFFFFFFFF),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 5 * SizeConfig.scale),
            OnBoardCustomButton(
              txt: 'Students',
              wth: 80 * SizeConfig.scale,
              ght: 25 * SizeConfig.scale,
              borderradiou: 10 * SizeConfig.scale,
              color: Colors.black,
              txtclr: Colors.white,
            ),
            // SizedBox(height: 20),
            OnboardCustomText(
              txt: 'Learn',
              fontsize: 54 * SizeConfig.scale,
              fontweight: FontWeight.w700,
            ),
            OnboardCustomText(
              txt: 'Better! Faster!',
              fontsize: 29 * SizeConfig.scale,
              fontweight: FontWeight.w400,
            ),
            SizedBox(height: 12 * SizeConfig.scale),
            OnboardCustomText(
              txt: 'Get matched with expert tutors who make',
              fontsize: 12 * SizeConfig.scale,
              fontweight: FontWeight.w400,
            ),
            SizedBox(height: 3 * SizeConfig.scale),
            OnboardCustomText(
              txt: 'learning easy and fun.',
              fontsize: 12 * SizeConfig.scale,
              fontweight: FontWeight.w400,
            ),
            SizedBox(height: 23 * SizeConfig.scale),
            SizedBox(
              height: 507 * SizeConfig.scale,
              width: double.infinity,
              child: Stack(
                children: [
                  Image.asset(
                    'assets/image/onboard/onboarding_bg_3.png',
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
                    child: InkWell(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => LoginScreen()),
                        );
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
