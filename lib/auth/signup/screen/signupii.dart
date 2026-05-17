import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tutor_vista/auth/cubit/authcubit_cubit.dart';
import 'package:tutor_vista/auth/cubit/authcubit_state.dart';
import 'package:tutor_vista/auth/customwidgets/authcustombutton.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextformfeild.dart';
import 'package:tutor_vista/auth/customwidgets/authcustomtextwidget.dart';
import 'package:tutor_vista/auth/signup/screen/signupiii.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class SignUpScreenII extends StatefulWidget {
  const SignUpScreenII({super.key});

  @override
  State<SignUpScreenII> createState() => _SignUpScreenIIState();
}

class _SignUpScreenIIState extends State<SignUpScreenII> {
  bool isChecked = false;

  // ✅ Controllers add kiye (validation ke liye)
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    //  final role = context.read<AuthCubit>().state.roleName;
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Color(0xffFFFFFF),
        // color: Colors.black,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              left: 20 * SizeConfig.scale,
              right: 20 * SizeConfig.scale,
            ),
            child: Column(
              children: [
                SizedBox(height: 50 * SizeConfig.scale),
                LinearProgressIndicator(
                  value: 1,
                  color: Color(0xff3C493D),
                  backgroundColor: Color(0xffC8D4C9),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: AuthCustomText(
                        txt: '2',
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
                  child: Row(
                    children: [
                      AuthCustomText(
                        txt: 'Already have an account?',
                        fontsize: 12 * SizeConfig.scale,
                        txtClr: Color(0xff788279),
                        fontweight: FontWeight.w400,
                      ),
                      AuthCustomText(
                        txt: ' Login.',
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
                    txt: 'Basic Info',
                    fontsize: 22 * SizeConfig.scale,
                    txtClr: Color(0xff1D221E),
                    fontweight: FontWeight.w800,
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: AuthCustomText(
                    txt: 'Let’s create your account.',
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff71727A),
                    fontweight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 20 * SizeConfig.scale),

                /// Email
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
                AuthCustomTextFormField(
                  hintText: 'name@email.com',
                  controller: emailController,
                ),

                /// Phone
                SizedBox(height: 5 * SizeConfig.scale),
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
                AuthCustomTextFormField(
                  hintText: '+923000000000',
                  controller: phoneController,
                ),

                /// Password
                SizedBox(height: 5 * SizeConfig.scale),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: AuthCustomText(
                    txt: 'Password',
                    fontsize: 12 * SizeConfig.scale,
                    txtClr: Color(0xff373D38),
                    fontweight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5 * SizeConfig.scale),
                AuthCustomTextFormField(
                  hintText: 'Create a passaword',
                  controller: passwordController,
                  obscureText: true, // ✅ add
                ),

                /// Confirm Password
                SizedBox(height: 5 * SizeConfig.scale),
                AuthCustomTextFormField(
                  hintText: 'Confirm password',
                  controller: confirmPasswordController,
                  obscureText: true, // ✅ add
                ),

                SizedBox(height: 20 * SizeConfig.scale),

                Row(
                  children: List.generate(4, (index) {
                    return Expanded(
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 3),
                        height: 6 * SizeConfig.scale,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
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
                Row(
                  children: [
                    Checkbox(
                      value: isChecked,
                      onChanged: (value) {
                        setState(() {
                          isChecked = value!;
                        });
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      side: BorderSide(
                        width: 1 * SizeConfig.scale,
                        color: Color(0xffC8D4C9),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 11 * SizeConfig.scale,
                              color: Color(0xff788279),
                            ),
                            children: [
                              TextSpan(text: "I've read and agree with the "),
                              TextSpan(
                                text: "Terms and Conditions",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(text: " and the "),
                              TextSpan(
                                text: "Privacy Policy",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(text: "."),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10 * SizeConfig.scale),

                /// ✅ Validation added
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    return InkWell(
                      onTap: () {
                        if (emailController.text.isEmpty ||
                            phoneController.text.isEmpty ||
                            passwordController.text.isEmpty ||
                            confirmPasswordController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Please fill all fields')),
                          );
                        } else if (passwordController.text !=
                            confirmPasswordController.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Passwords do not match')),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SignUPScreenIII(),
                            ),
                          );
                        }
                      },
                      child: Authcustombutton(
                        ght: 45 * SizeConfig.scale,
                        wth: double.infinity,
                        color: Color(0xff3C493D),
                        txt: 'Continue',
                        txtclr: Colors.white,
                      ),
                    );
                  },
                ),

                SizedBox(height: 10 * SizeConfig.scale),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 1,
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
                      height: 1 * SizeConfig.scale,
                      width: 144 * SizeConfig.scale,
                      color: Color(0xffC8D4C9),
                    ),
                  ],
                ),

                SizedBox(height: 10 * SizeConfig.scale),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/image/signup/signupi.png',
                      width: 40 * SizeConfig.scale,
                      height: 40 * SizeConfig.scale,
                    ),
                    SizedBox(width: 5 * SizeConfig.scale),
                    Image.asset(
                      'assets/image/signup/signupii.png',
                      width: 40 * SizeConfig.scale,
                      height: 40 * SizeConfig.scale,
                    ),
                    SizedBox(width: 5 * SizeConfig.scale),
                    Image.asset(
                      'assets/image/signup/signupiii.png',
                      width: 40 * SizeConfig.scale,
                      height: 40 * SizeConfig.scale,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
