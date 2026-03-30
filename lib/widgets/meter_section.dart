// import 'package:flutter/material.dart';



// class InputField extends StatelessWidget {
//   final TextEditingController controller;
//   final String hint;
//   final IconData icon;
//   final Color focusColor;

//   const InputField({super.key, required this.controller, required this.hint, required this.icon, required this.focusColor});

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       controller: controller,
//       keyboardType: TextInputType.number,
//       decoration: InputDecoration(
//         hintText: hint,
//         prefixIcon: Icon(icon, color: focusColor),
//         filled: true,
//         fillColor: Colors.white.withOpacity(0.6),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
//         focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: focusColor, width: 1.5)),
//       ),
//     );
//   }
// }