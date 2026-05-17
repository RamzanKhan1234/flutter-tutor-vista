// import 'package:flutter/material.dart';
// import 'package:tutor_vista/home/student/customwidget/studentcustombutton.dart';
// import 'package:tutor_vista/home/student/customwidget/studentcustomtextwidget.dart';
// import 'package:tutor_vista/home/student/home/screen/homeiii.dart';

// class HomeScreenII extends StatelessWidget {
//   const HomeScreenII({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         actions: [
//           CircleAvatar(
//             backgroundImage: AssetImage('assets/image/appbar/appbari.png'),
//           ),
//           SizedBox(width: 10),
//           Image.asset('assets/image/appbar/appbarii.png'),
//           SizedBox(width: MediaQuery.sizeOf(context).width * 0.3),
//           Image.asset('assets/image/appbar/appbariii.png'),
//           SizedBox(width: MediaQuery.sizeOf(context).width * 0.01),
//           Image.asset('assets/image/appbar/appbariv.png'),
//           SizedBox(width: MediaQuery.sizeOf(context).width * 0.04),
//         ],
//         // elevation: 0,
//         bottom: PreferredSize(
//           preferredSize: Size.fromHeight(5),
//           child: Material(
//             elevation: 3,
//             child: Container(height: 2, color: Colors.grey.shade300),
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.only(left: 20, right: 20),
//         child: SizedBox(
//           width: double.infinity,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               SizedBox(height: MediaQuery.sizeOf(context).height * 0.04),
//               Image.asset('assets/image/home/screen1/homei.png'),
//               SizedBox(height: 10),
//               StudentCustomTextWidget(
//                 txt: 'Hello! Emma',
//                 fontweight: FontWeight.w700,
//                 fontsize: 16,
//               ),
//               StudentCustomTextWidget(
//                 txt: 'Learn more, Teach more, Be more',
//                 fontweight: FontWeight.w400,
//                 fontsize: 12,
//               ),
//               SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
//               Container(
//                 height: MediaQuery.sizeOf(context).height * 0.2,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Color(0xffE7FAE8),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Stack(
//                   children: [
//                     Positioned(
//                       top: MediaQuery.sizeOf(context).height * 0.03,
//                       left: MediaQuery.sizeOf(context).height * 0.02,
//                       child: Image.asset(
//                         'assets/image/home/screen1/homeii.png',
//                       ),
//                     ),
//                     Positioned(
//                       top: MediaQuery.sizeOf(context).height * 0.02,
//                       left: MediaQuery.sizeOf(context).height * 0.12,
//                       child: SizedBox(
//                         width: MediaQuery.sizeOf(context).width * 0.6,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             StudentCustomTextWidget(
//                               txt: 'Hello! Emma',
//                               fontweight: FontWeight.w700,
//                               fontsize: 16,
//                             ),
//                             StudentCustomTextWidget(
//                               txt:
//                                   'Post a requirement and well connect you to qualified tutors.',
//                               fontweight: FontWeight.w400,
//                               fontsize: 12,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     Positioned(
//                       top: MediaQuery.sizeOf(context).height * 0.12,
//                       left: MediaQuery.sizeOf(context).width * 0.4,
//                       child: Material(
//                         elevation: 1,
//                         borderRadius: BorderRadius.circular(25),
//                         child: StudentCustomButtonWidget(
//                           wth: MediaQuery.sizeOf(context).width * 0.4,
//                           ght: MediaQuery.sizeOf(context).height * 0.05,
//                           color: Colors.white,
//                           borderradiou: 25,
//                           txt: 'Post Requirment',
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
//               Container(
//                 height: 1,
//                 width: double.infinity,
//                 color: Color(0xffC8D4C9),
//               ),
//               SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
//               Container(
//                 height: MediaQuery.sizeOf(context).height * 0.25,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Color(0xffF2F2F2),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.only(
//                         left: 20,
//                         right: 20,
//                         top: 20,
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             children: [
//                               StudentCustomTextWidget(
//                                 txt: 'Online Subject tutor required in -',
//                                 fontweight: FontWeight.w700,
//                                 fontsize: 14,
//                                 txtClr: Colors.black,
//                               ),
//                               Spacer(),
//                               Image.asset(
//                                 'assets/image/home/screen2/homei.png',
//                               ),
//                             ],
//                           ),
//                           StudentCustomTextWidget(
//                             txt: 'Johar Town, Lahore',
//                             fontweight: FontWeight.w700,
//                             fontsize: 14,
//                             txtClr: Colors.black,
//                           ),
//                           SizedBox(height: 10),

//                           Row(
//                             children: [
//                               StudentCustomTextWidget(
//                                 txt: 'Posted Date:',
//                                 fontweight: FontWeight.w400,
//                                 fontsize: 10,
//                                 txtClr: Color(0xff5A5A5A),
//                               ),
//                               SizedBox(width: 8),
//                               StudentCustomTextWidget(
//                                 txt: '06 Feb, 2025',
//                                 fontweight: FontWeight.w700,
//                                 fontsize: 10,
//                                 txtClr: Color(0xff5A5A5A),
//                               ),
//                               SizedBox(width: 20),
//                               StudentCustomTextWidget(
//                                 txt: 'Status:',
//                                 fontweight: FontWeight.w400,
//                                 fontsize: 10,
//                                 txtClr: Color(0xff5A5A5A),
//                               ),
//                               SizedBox(width: 8),
//                               StudentCustomTextWidget(
//                                 txt: 'Active',
//                                 fontweight: FontWeight.w700,
//                                 fontsize: 10,
//                                 txtClr: Color(0xff5A5A5A),
//                               ),
//                             ],
//                           ),

//                           SizedBox(height: 5),

//                           StudentCustomTextWidget(
//                             txt: 'Rs 4,000/hour',
//                             fontweight: FontWeight.w700,
//                             fontsize: 12,
//                             txtClr: Colors.black,
//                           ),
//                           SizedBox(height: 5),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               Icon(Icons.location_on),
//                               StudentCustomTextWidget(
//                                 txt: 'Johar town, Lahore, Punjab, Pakistan',
//                                 fontweight: FontWeight.w400,
//                                 fontsize: 12,
//                                 txtClr: Color(0xff5A5A5A),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                     Spacer(),
//                     Row(
//                       children: [
//                         Container(
//                           height: MediaQuery.sizeOf(context).height * 0.06,
//                           width: MediaQuery.sizeOf(context).width * 0.44,
//                           decoration: BoxDecoration(
//                             color: Color(0xff3C493D),
//                             borderRadius: BorderRadius.only(
//                               bottomLeft: Radius.circular(20),
//                             ),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Image.asset(
//                                 'assets/image/home/screen2/homeii.png',
//                               ),
//                               SizedBox(width: 5),

//                               StudentCustomTextWidget(
//                                 txt: 'Message',
//                                 fontweight: FontWeight.w400,
//                                 fontsize: 12,
//                                 txtClr: Colors.white,
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           height: MediaQuery.sizeOf(context).height * 0.06,
//                           width: MediaQuery.sizeOf(context).width * 0.44,
//                           decoration: BoxDecoration(
//                             color: Color(0xffC8D4C9),
//                             borderRadius: BorderRadius.only(
//                               bottomRight: Radius.circular(20),
//                             ),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               Image.asset(
//                                 'assets/image/home/screen2/homeiii.png',
//                               ),
//                               SizedBox(width: 5),

//                               InkWell(
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (_) => HomeScreenIII(),
//                                     ),
//                                   );
//                                 },
//                                 child: StudentCustomTextWidget(
//                                   txt: 'Suggested Tutor',
//                                   fontweight: FontWeight.w400,
//                                   fontsize: 12,
//                                   txtClr: Color(0xff3C493D),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               StudentCustomTextWidget(
//                 txt: 'No requirements posted yet',
//                 fontweight: FontWeight.w400,
//                 fontsize: 12,
//                 txtClr: Color(0xff788279),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
