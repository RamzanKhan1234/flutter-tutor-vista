import 'package:flutter/material.dart';
import 'package:tutor_vista/onboard/screens/screeni.dart';
import 'package:tutor_vista/onboard/screens/screenii.dart';
import 'package:tutor_vista/onboard/screens/screeniii.dart';
import 'package:tutor_vista/utilities/sizeconfigs.dart';

class ScreenSlider extends StatefulWidget {
  const ScreenSlider({super.key});

  @override
  State<ScreenSlider> createState() => _ScreenSliderState();
}

class _ScreenSliderState extends State<ScreenSlider> {
  final PageController _controller = PageController();

  int currentIndex = 0;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 40 * SizeConfig.scale),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return Container(
                margin: EdgeInsets.all(5),
                width: currentIndex == index
                    ? 80 * SizeConfig.scale
                    : 80 * SizeConfig.scale,
                height: currentIndex == index
                    ? 3 * SizeConfig.scale
                    : 3 * SizeConfig.scale,
                decoration: BoxDecoration(
                  color: currentIndex == index ? Colors.black : Colors.grey,
                  borderRadius: BorderRadius.circular(8 * SizeConfig.scale),
                  // shape: BoxShape.circle,
                ),
              );
            }),
          ),
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              children: [
                OnboardScreenI(controller: _controller), // ✅ change
                OnboardScreenII(controller: _controller), // ✅ change
                OnBoardScreenIII(controller: _controller), // ✅ change
              ],
            ),
          ),
        ],
      ),
    );
  }
}
