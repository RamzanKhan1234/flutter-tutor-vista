import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tutor_vista/auth/authrepository.dart';
import 'package:tutor_vista/auth/cubit/authcubit_cubit.dart';
import 'package:tutor_vista/onboard/screens/screenslider.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => AuthCubit(AuthRepository()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ScreenSlider());
  }
}
