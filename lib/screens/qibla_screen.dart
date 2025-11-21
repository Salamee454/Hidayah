// import 'dart:math';

// import 'package:flutter/material.dart';
// import 'package:flutter_compass/flutter_compass.dart';
// import 'package:muslim_pro_replica/main.dart';
// import 'package:muslim_pro_replica/provider/qibla_direction.dart';
// import 'package:provider/provider.dart';

// class QiblaScreen extends StatefulWidget {
//   const QiblaScreen({super.key});

//   @override
//   State<QiblaScreen> createState() => _QiblaScreenState();
// }

// class _QiblaScreenState extends State<QiblaScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(
//       () =>
//           Provider.of<QiblaDirection>(
//             context,
//             listen: false,
//           ).getQiblaDirection(),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<QiblaDirection>(context);
//     if (provider.isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     return StreamBuilder<CompassEvent?>(
//       stream: FlutterCompass.events,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         dynamic compassHeading = snapshot.data ?? 0;
//         final qiblaAngle = provider.qiblaDirection ?? 0;

//         // Calculate the difference between heading and Qibla direction
//         double difference = (qiblaAngle - compassHeading).abs();
//         if (difference > 180)
//           difference = 360 - difference; // handle wrap-around

//         bool isFacingQibla = difference <= 5; // within ±5 degrees

//         return Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Transform.rotate(
//               angle: (qiblaAngle - compassHeading) * (pi / 180),
//               // child: Image.asset("assets/compass.png", height: 300),
//             ),
//             const SizedBox(height: 20),
//             Text(
//               isFacingQibla ? "✅ Facing Qibla" : "❌ Not Facing Qibla",
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: isFacingQibla ? Colors.green : Colors.red,
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
