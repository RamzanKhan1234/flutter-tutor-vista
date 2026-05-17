import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tutor_vista/auth/cubit/authcubit_cubit.dart';
import 'package:tutor_vista/auth/cubit/authcubit_state.dart';
import 'package:tutor_vista/auth/customwidgets/authcustombutton.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextwidget.dart';
import 'package:tutor_vista/auth/signup/screen/signupii.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class SignUpScreenI extends StatefulWidget {
  const SignUpScreenI({super.key});

  @override
  State<SignUpScreenI> createState() => _SignUpScreenIState();
}

class _SignUpScreenIState extends State<SignUpScreenI> {
  // int selectedValue = 0;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Color(0xffFFFFFF),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              left: 20 * SizeConfig.scale,
              right: 20 * SizeConfig.scale,
            ),
            child: SingleChildScrollView(
              child: BlocBuilder<AuthCubit, AuthState>(
                builder: (context, state) {
                  return Column(
                    children: [
                      SizedBox(height: 50 * SizeConfig.scale),
                      LinearProgressIndicator(
                        value: 0.5,
                        color: Color(0xff3C493D),
                        backgroundColor: Color(0xffC8D4C9),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: AuthCustomText(
                              txt: '1',
                              fontsize: 12 * SizeConfig.scale,
                              txtClr: Color(0xff1D221E),
                              fontweight: FontWeight.w400,
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: AuthCustomText(
                              txt: '/2',
                              fontsize: 12 * SizeConfig.scale,
                              txtClr: Color(0xff1D221E),
                              fontweight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5 * SizeConfig.scale),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: AuthCustomText(
                          txt: 'Sign up',
                          fontsize: 16 * SizeConfig.scale,
                          txtClr: Color(0xff1D221E),
                          fontweight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 5 * SizeConfig.scale),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: AuthCustomText(
                          txt: 'Already have an account? Login.',
                          fontsize: 12 * SizeConfig.scale,
                          txtClr: Color(0xff788279),
                          fontweight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 20 * SizeConfig.scale),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: AuthCustomText(
                          txt: 'Start Your Journey',
                          fontsize: 22 * SizeConfig.scale,
                          txtClr: Color(0xff1D221E),
                          fontweight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 5 * SizeConfig.scale),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: AuthCustomText(
                          txt: 'Start Your Journey',
                          fontsize: 12 * SizeConfig.scale,
                          txtClr: Color(0xff71727A),
                          fontweight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 20 * SizeConfig.scale),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: AuthCustomText(
                          txt: 'Select Role',
                          fontsize: 12 * SizeConfig.scale,
                          txtClr: Color(0xff71727A),
                          fontweight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10 * SizeConfig.scale),
                      InkWell(
                        onTap: () {
                          context.read<AuthCubit>().selectRole(1);
                        },
                        child: Container(
                          height: 80 * SizeConfig.scale,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(
                              15 * SizeConfig.scale,
                            ),
                            border: Border.all(
                              width: 1 * SizeConfig.scale,
                              color: state.selectedRole == 1
                                  ? Colors.black
                                  : Color(0xffC8D4C9),
                            ),
                          ),
                          child: Row(
                            children: [
                              Radio<int>(
                                value: 1,
                                groupValue: state.selectedRole,
                                onChanged: (value) {
                                  context.read<AuthCubit>().selectRole(value!);
                                },
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AuthCustomText(
                                    txt: 'Parent / Student',
                                    fontsize: 14 * SizeConfig.scale,
                                    txtClr: Color(0xff1D221E),
                                    fontweight: FontWeight.w700,
                                  ),
                                  AuthCustomText(
                                    txt: 'Unlock your full learning potential.',
                                    fontsize: 10 * SizeConfig.scale,
                                    txtClr: Color(0xff1D221E),
                                    fontweight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10 * SizeConfig.scale),
                      InkWell(
                        onTap: () {
                          context.read<AuthCubit>().selectRole(2);
                        },
                        child: Container(
                          height: 80 * SizeConfig.scale,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(
                              15 * SizeConfig.scale,
                            ),
                            border: Border.all(
                              width: 1 * SizeConfig.scale,
                              color: state.selectedRole == 2
                                  ? Colors.black
                                  : Color(0xffC8D4C9),
                            ),
                          ),
                          child: Row(
                            children: [
                              Radio<int>(
                                value: 2,
                                groupValue: state.selectedRole,
                                onChanged: (value) {
                                  context.read<AuthCubit>().selectRole(value!);
                                },
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AuthCustomText(
                                    txt: 'Tutor',
                                    fontsize: 14 * SizeConfig.scale,
                                    txtClr: Color(0xff1D221E),
                                    fontweight: FontWeight.w700,
                                  ),
                                  AuthCustomText(
                                    txt: 'Inspire minds and make an impact.',
                                    fontsize: 10 * SizeConfig.scale,
                                    txtClr: Color(0xff1D221E),
                                    fontweight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10 * SizeConfig.scale),
                      Image.asset(
                        'assets/image/signup/singup.png',
                        width: double.infinity,
                        height: 280 * SizeConfig.scale,
                      ),
                      SizedBox(height: 10 * SizeConfig.scale),
                      InkWell(
                        onTap: () {
                          final role = context
                              .read<AuthCubit>()
                              .state
                              .selectedRole;

                          if (role == 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Please select any role')),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SignUpScreenII(),
                              ),
                            );
                          }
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
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
