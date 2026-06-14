
import 'dart:ui';
import 'package:flutter/material.dart';
import '../app_data.dart';

class ChallengesScreen extends StatefulWidget {
const ChallengesScreen({super.key});

@override
State<ChallengesScreen> createState() =>
_ChallengesScreenState();
}

class _ChallengesScreenState
extends State<ChallengesScreen> {

int challenge1State = 0;
int challenge2State = 0;
int challenge3State = 0;

void handleChallenge(
int challengeNo,
int rewardPoints,
) {
setState(() {
if (challengeNo == 1) {
if (challenge1State == 0) {
challenge1State = 1;
} else if (challenge1State == 1) {
challenge1State = 2;
AppData.ecoPoints += rewardPoints;
}
}

if (challengeNo == 2) {
if (challenge2State == 0) {
challenge2State = 1;
} else if (challenge2State == 1) {
challenge2State = 2;
AppData.ecoPoints += rewardPoints;
}
}

if (challengeNo == 3) {
if (challenge3State == 0) {
challenge3State = 1;
} else if (challenge3State == 1) {
challenge3State = 2;
AppData.ecoPoints += rewardPoints;
}
}
});
}

String buttonText(int state) {
if (state == 0) return "Start Challenge";
if (state == 1) return "Complete Challenge";
return "Completed ✅";
}

@override
Widget build(BuildContext context) {
return Scaffold(
body: Stack(
children: [
Container(
decoration: const BoxDecoration(
gradient: LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: [
Color(0xff02110A),
Color(0xff0A2216),
Color(0xff143A2B),
],
),
),
),

SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
const Center(
child: Text(
"Challenges 🌱",
style: TextStyle(
color: Colors.white,
fontSize: 30,
fontWeight:
FontWeight.bold,
),
),
),

const SizedBox(height: 20),

Center(
child: Text(
"Eco Points : ${AppData.ecoPoints}",
style: const TextStyle(
color: Color(0xff8DFF73),
fontSize: 20,
fontWeight:
FontWeight.bold,
),
),
),

const SizedBox(height: 25),

challengeCard(
icon: Icons.eco,
title:
"Use Reusable Bottle",
points:
"Earn 20 Points",
progress: 0.7,
iconColor:
const Color(0xff8DFF73),
buttonLabel:
buttonText(
challenge1State),
onPressed:
challenge1State == 2
? null
    : () =>
handleChallenge(
1,
20,
),
),

const SizedBox(height: 15),

challengeCard(
icon:
Icons.directions_walk,
title: "Walk 2 km",
points:
"Earn 30 Points",
progress: 0.5,
iconColor:
Colors.lightBlueAccent,
buttonLabel:
buttonText(
challenge2State),
onPressed:
challenge2State == 2
? null
    : () =>
handleChallenge(
2,
30,
),
),

const SizedBox(height: 15),

challengeCard(
icon: Icons
    .energy_savings_leaf,
title:
"Save Electricity",
points:
"Earn 40 Points",
progress: 0.3,
iconColor:
const Color(0xffFFD54F),
buttonLabel:
buttonText(
challenge3State),
onPressed:
challenge3State == 2
? null
    : () =>
handleChallenge(
3,
40,
),
),
],
),
),
),
],
),
);
}

Widget challengeCard({
required IconData icon,
required String title,
required String points,
required double progress,
required Color iconColor,
required String buttonLabel,
required VoidCallback? onPressed,
}) {
return HoverCard(
child: ClipRRect(
borderRadius:
BorderRadius.circular(25),
child: BackdropFilter(
filter: ImageFilter.blur(
sigmaX: 12,
sigmaY: 12,
),
child: Container(
padding:
const EdgeInsets.all(18),
decoration: BoxDecoration(
borderRadius:
BorderRadius.circular(
25),
color:
const Color(0xff0F2A1D)
    .withOpacity(0.60),
border: Border.all(
color: Colors.white
    .withOpacity(0.15),
),
),
child: Column(
children: [
Row(
children: [
Icon(
icon,
color: iconColor,
size: 40,
),
const SizedBox(
width: 15),
Expanded(
child: Column(
crossAxisAlignment:
CrossAxisAlignment
    .start,
children: [
Text(
title,
style:
const TextStyle(
color:
Colors.white,
fontSize:
18,
fontWeight:
FontWeight
    .bold,
),
),
Text(
points,
style:
const TextStyle(
color: Colors
    .white70,
),
),
],
),
),
],
),

const SizedBox(height: 15),

LinearProgressIndicator(
value: progress,
minHeight: 8,
color: iconColor,
backgroundColor:
Colors.white24,
),

const SizedBox(height: 15),

SizedBox(
width: double.infinity,
child: ElevatedButton(
onPressed:
onPressed,
style:
ElevatedButton
    .styleFrom(
backgroundColor:
iconColor,
foregroundColor:
Colors.black,
),
child: Text(
buttonLabel,
style:
const TextStyle(
fontWeight:
FontWeight
    .bold,
),
),
),
),
],
),
),
),
),
);
}
}

class HoverCard extends StatefulWidget {
final Widget child;

const HoverCard({
super.key,
required this.child,
});

@override
State<HoverCard> createState() =>
_HoverCardState();
}

class _HoverCardState
extends State<HoverCard> {
bool hovering = false;

@override
Widget build(BuildContext context) {
return MouseRegion(
onEnter: (_) =>
setState(() => hovering = true),
onExit: (_) =>
setState(() => hovering = false),
child: AnimatedContainer(
duration:
const Duration(milliseconds: 60),
transform: Matrix4.identity()
..scale(
hovering ? 1.02 : 1.0),
child: widget.child,
),
);
}
}

