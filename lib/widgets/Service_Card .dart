// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_graduation/screen/Home_page.dart';

// class ServiceCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final List<Color> colors;
//   final VoidCallback onTap;
//   final AnimationController controller;

//   const ServiceCard({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.colors,
//     required this.onTap,
//     required this.controller,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: controller,
//       builder: (context, child) {
//         return CustomPaint(
//           painter: GradientBorderPainter(
//             gradientColors: colors,
//             rotationPercent: controller.value,
//             strokeWidth: 2.5,
//             borderRadius: 25.0,
//           ),
//           child: InkWell(
//             onTap: onTap,
//             borderRadius: BorderRadius.circular(25),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(25),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.55),
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: colors[0].withOpacity(0.1),
//                           shape: BoxShape.circle,
//                         ),
//                         child: Icon(icon, size: 35, color: colors[0]),
//                       ),
//                       const SizedBox(height: 12),
//                       Text(
//                         title,
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 15,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }