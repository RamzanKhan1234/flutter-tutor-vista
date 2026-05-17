// import 'package:flutter/material.dart';

// class StudentCustomAppBar extends StatelessWidget
//     implements PreferredSizeWidget {
//   const StudentCustomAppBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       actions: [
//         CircleAvatar(
//           backgroundImage: AssetImage('assets/image/appbar/appbari.png'),
//         ),
//         SizedBox(width: 10),
//         Image.asset('assets/image/appbar/appbarii.png'),
//         SizedBox(width: MediaQuery.sizeOf(context).width * 0.3),
//         Image.asset('assets/image/appbar/appbariii.png'),
//         SizedBox(width: MediaQuery.sizeOf(context).width * 0.01),
//         Image.asset('assets/image/appbar/appbariv.png'),
//         SizedBox(width: MediaQuery.sizeOf(context).width * 0.04),
//       ],
//       // elevation: 0,
//       bottom: PreferredSize(
//         preferredSize: Size.fromHeight(5),
//         child: Material(
//           elevation: 3,
//           child: Container(height: 2, color: Colors.grey.shade300),
//         ),
//       ),
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

// // box-shadow: 0px 2px 4px 0px #00000040;


//check in free time