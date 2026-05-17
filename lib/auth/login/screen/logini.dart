import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tutor_vista/auth/authrepository.dart';
import 'package:tutor_vista/auth/cubit/authcubit_cubit.dart';
import 'package:tutor_vista/auth/cubit/authcubit_state.dart';
import 'package:tutor_vista/auth/customwidgets/authcustombutton.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextformfeild.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextwidget.dart';
import 'package:tutor_vista/auth/forgetpassword/screen/forgeti.dart';
import 'package:tutor_vista/auth/signup/screen/signupi.dart';
import 'package:tutor_vista/home/student/home/screen/homei.dart';
import 'package:tutor_vista/home/teacher/home/screen/teacherhomescreeni.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

final TextEditingController emailController = TextEditingController();
final TextEditingController passwordcontroller = TextEditingController();

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return BlocProvider(
      create: (context) => AuthCubit(AuthRepository()),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: Color(0xffFFFFFF),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 390 * SizeConfig.scale,
                  child: Stack(
                    children: [
                      Image.asset('assets/image/login/logini.png'),
                      Positioned(
                        top: 150 * SizeConfig.scale,
                        left: 55 * SizeConfig.scale,
                        child: Container(
                          height: 190,
                          width: 250,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(
                              20 * SizeConfig.scale,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2), // 👈 fix
                                blurRadius: 10 * SizeConfig.scale,
                                offset: Offset(
                                  0 * SizeConfig.scale,
                                  5 * SizeConfig.scale,
                                ),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: 60 * SizeConfig.scale,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0xff3C493D),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(
                                      20 * SizeConfig.scale,
                                    ),
                                    topRight: Radius.circular(
                                      20 * SizeConfig.scale,
                                    ),
                                  ),
                                ),
                                child: Center(
                                  child: AuthCustomText(
                                    txt: 'Login',
                                    fontsize: 31 * SizeConfig.scale,
                                    txtClr: Colors.white,
                                    fontweight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10 * SizeConfig.scale),
                              AuthCustomText(
                                txt: 'To support with pride',
                                fontsize: 10 * SizeConfig.scale,
                                txtClr: Color(0xff1D221E),
                                fontweight: FontWeight.w400,
                              ),
                              SizedBox(height: 10 * SizeConfig.scale),
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 35 * SizeConfig.scale,
                                  right: 35 * SizeConfig.scale,
                                ),
                                child: Container(
                                  height: 1 * SizeConfig.scale,
                                  width: double.infinity,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 10 * SizeConfig.scale),
                              AuthCustomText(
                                txt: 'To learn with passion',
                                fontsize: 10 * SizeConfig.scale,
                                txtClr: Color(0xff1D221E),
                                fontweight: FontWeight.w400,
                              ),
                              SizedBox(height: 10 * SizeConfig.scale),
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 35 * SizeConfig.scale,
                                  right: 35 * SizeConfig.scale,
                                ),
                                child: Container(
                                  height: 1,
                                  width: double.infinity,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 10 * SizeConfig.scale),
                              AuthCustomText(
                                txt: 'To teach with impact',
                                fontsize: 10 * SizeConfig.scale,
                                txtClr: Color(0xff1D221E),
                                fontweight: FontWeight.w400,
                              ),
                              SizedBox(height: 10 * SizeConfig.scale),
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 35 * SizeConfig.scale,
                                  right: 35 * SizeConfig.scale,
                                ),
                                child: Container(
                                  height: 1 * SizeConfig.scale,
                                  width: double.infinity,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 294 * SizeConfig.scale,
                        top: 145 * SizeConfig.scale,
                        child: Container(
                          height: 20 * SizeConfig.scale,
                          width: 20 * SizeConfig.scale,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 360 * SizeConfig.scale,
                        left: 0,
                        right: 0,
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 30 * SizeConfig.scale,
                              right: 30 * SizeConfig.scale,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: Alignment.bottomLeft,
                                  child: AuthCustomText(
                                    txt: 'Let’s go!',
                                    fontsize: 16 * SizeConfig.scale,
                                    txtClr: Color(0xff1D221E),
                                    fontweight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(height: 15 * SizeConfig.scale),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 30 * SizeConfig.scale,
                    right: 30 * SizeConfig.scale,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        AuthCustomTextFormField(
                          hintText: 'Email Address / Phone Number',
                          labelText: 'Email Address / Phone Number',
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 15 * SizeConfig.scale),
                        AuthCustomTextFormField(
                          hintText: 'Password',
                          labelText: 'Password',
                          controller: passwordcontroller,
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: true, // 👈 sirf yahan true
                        ),
                        SizedBox(height: 15 * SizeConfig.scale),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ForgetScreenI(),
                                ),
                              );
                            },
                            child: AuthCustomText(
                              txt: 'Forgot password?',
                              fontsize: 12 * SizeConfig.scale,
                              txtClr: Color(0xff1D221E),
                              fontweight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        BlocConsumer<AuthCubit, AuthState>(
                          listener: (context, state) {
                            // ❌ Error show
                            if (state.errorLogin != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(state.errorLogin!)),
                              );
                              print(state.errorLogin.toString());
                            }

                            // ✅ Success navigation
                            if (state.isSuccessLogin &&
                                state.loginModel != null) {
                              if (state.loginModel!.userType == "teacher") {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TeacherHomeScreenI(),
                                  ),
                                );
                              } else {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => HomeScreenI(),
                                  ),
                                );
                              }
                            }
                          },

                          builder: (context, state) {
                            return Column(
                              children: [
                                /// 🔹 LOGIN BUTTON
                                InkWell(
                                  onTap: state.isLoadingLogin
                                      ? null
                                      : () {
                                          final email = emailController.text
                                              .trim();
                                          final password = passwordcontroller
                                              .text
                                              .trim();

                                          if (email.isEmpty ||
                                              password.isEmpty) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  "Please fill all fields",
                                                ),
                                              ),
                                            );
                                            return;
                                          }

                                          context.read<AuthCubit>().login(
                                            email,
                                            password,
                                          );
                                        },

                                  child: Authcustombutton(
                                    wth: double.infinity,
                                    ght: 50 * SizeConfig.scale,
                                    txt: state.isLoadingLogin
                                        ? 'Loading...'
                                        : 'Login',
                                    borderradiou: 12 * SizeConfig.scale,
                                    txtclr: Colors.white,
                                    color: Colors.black,
                                  ),
                                ),

                                SizedBox(height: 5 * SizeConfig.scale),

                                /// 🔹 baaki UI same rehne do
                              ],
                            );
                          },
                        ),
                        SizedBox(height: 5 * SizeConfig.scale),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AuthCustomText(
                              txt: 'Not a member?',
                              fontsize: 12 * SizeConfig.scale,
                              txtClr: Color(0xff1D221E),
                              fontweight: FontWeight.w400,
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => SignUpScreenI(),
                                  ),
                                );
                              },
                              child: AuthCustomText(
                                txt: ' Register now',
                                fontsize: 12 * SizeConfig.scale,
                                txtClr: Color(0xff1D221E),
                                fontweight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5 * SizeConfig.scale),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 1 * SizeConfig.scale,
                              color: Color(0xffC8D4C9),
                              width: 130 * SizeConfig.scale,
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
                              height: 1 * SizeConfig.scale,
                              color: Color(0xffC8D4C9),
                              width: 130 * SizeConfig.scale,
                            ),
                          ],
                        ),
                        SizedBox(height: 10 * SizeConfig.scale),
                        Authcustombutton(
                          wth: double.infinity,
                          ght: 50 * SizeConfig.scale,
                          imagePath: 'assets/image/login/loginii.png',
                          txt: 'Continue with Google',
                          borderradiou: 12 * SizeConfig.scale,
                          txtclr: Colors.black,
                          color: Colors.white,
                          borderColor: Color(0xffE7E9E7),
                          borderWidth: 1 * SizeConfig.scale,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
