import 'package:flutter/material.dart';

// screenWidth / screenHeight: for exact pixel math.

// blockWidth / blockHeight: for relative, responsive layouts (recommended for modern UIs).

class SizeConfig {
  static late double screenWidth;
  static late double screenHeight;
  static late double blockWidth;
  static late double blockHeight;

  static void init(BuildContext context) {
    final mediaQueryData = MediaQuery.of(context);
    screenWidth = mediaQueryData.size.width;
    screenHeight = mediaQueryData.size.height;
    blockWidth = screenWidth / 100;
    blockHeight = screenHeight / 100;
  }
}


// import 'package:flutter/material.dart';
// import 'package:rootsapp/utils/size_config.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig.init(context); // 👈 Call this first

//     return Scaffold(
//       body: Center(
//         child: Container(
//           width: SizeConfig.screenWidth * 0.8,   // 80% of screen width
//           height: SizeConfig.screenHeight * 0.3, // 30% of screen height
//           color: Colors.teal,
//           child: const Center(child: Text('Responsive Container')),
//         ),
//       ),
//     );
//   }
// }