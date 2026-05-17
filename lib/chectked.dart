import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class CheckedScreen extends StatefulWidget {
  const CheckedScreen({super.key});

  @override
  State<CheckedScreen> createState() => _CheckedScreenState();
}

class _CheckedScreenState extends State<CheckedScreen> {
  String path =
      'assets/image/login/Gemini_Generated_Image_l2474vl2474vl2471.svg';

  @override
  void initState() {
    super.initState();
    checkAsset();
  }

  Future<void> checkAsset() async {
    try {
      await rootBundle.load(path);
      print("✅ Image loaded successfully: $path");
    } catch (e) {
      print("❌ Error loading image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 150),

          SvgPicture.asset(path, width: 200, height: 200),

          InkWell(
            onTap: () {
              print("Path: $path");
            },
            child: Container(height: 30, width: 30, color: Colors.amber),
          ),
        ],
      ),
    );
  }
}
