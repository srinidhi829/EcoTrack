import 'dart:ui';
import 'package:flutter/material.dart';
import '../app_data.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  bool habit1Done = false;
  bool habit2Done = false;
  bool habit3Done = false;

  void completeHabit(int habitNo) {
    setState(() {
      if (habitNo == 1 && !habit1Done) {
        habit1Done = true;
        AppData.ecoPoints += 10;
        AppData.streak++;
      }

      if (habitNo == 2 && !habit2Done) {
        habit2Done = true;
        AppData.ecoPoints += 10;
        AppData.streak++;
      }

      if (habitNo == 3 && !habit3Done) {
        habit3Done = true;
        AppData.ecoPoints += 10;
        AppData.streak++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    "Habits 🌿",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xff0F2A1D),
                        Color(0xff1F5C42),
                      ],
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0xff8DFF73),
                        blurRadius: 20,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.eco,
                        color: Color(0xff8DFF73),
                        size: 60,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Daily Eco Habits",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Track your sustainable lifestyle",
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    "Eco Points: ${AppData.ecoPoints}",
                    style: const TextStyle(
                      color: Color(0xff8DFF73),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Center(
                  child: Text(
                    "🔥 Streak: ${AppData.streak} Days",
                    style: const TextStyle(
                      color: Colors.orange,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                habitCard(
                  icon: Icons.water_drop,
                  title: "Use Reusable Bottle",
                  streak: "12 Day Streak",
                  progress: 0.9,
                  color: Colors.lightBlueAccent,
                  completed: habit1Done,
                  onPressed: () => completeHabit(1),
                ),

                const SizedBox(height: 15),

                habitCard(
                  icon: Icons.eco,
                  title: "Avoid Plastic Bags",
                  streak: "8 Day Streak",
                  progress: 0.7,
                  color: const Color(0xff8DFF73),
                  completed: habit2Done,
                  onPressed: () => completeHabit(2),
                ),

                const SizedBox(height: 15),

                habitCard(
                  icon: Icons.energy_savings_leaf,
                  title: "Save Electricity",
                  streak: "15 Day Streak",
                  progress: 0.95,
                  color: const Color(0xffFFD54F),
                  completed: habit3Done,
                  onPressed: () => completeHabit(3),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget habitCard({
    required IconData icon,
    required String title,
    required String streak,
    required double progress,
    required Color color,
    required bool completed,
    required VoidCallback onPressed,
  }) {
    return HoverCard(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 12,
            sigmaY: 12,
          ),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: const Color(0xff0F2A1D).withOpacity(0.60),
              border: Border.all(
                color: Colors.white.withOpacity(0.15),
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.15),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      icon,
                      color: color,
                      size: 40,
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            streak,
                            style: const TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                ClipRRect(
                  borderRadius:
                  BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor:
                    Colors.white24,
                    color: color,
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed:
                    completed ? null : onPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor:
                      Colors.black,
                      elevation: 5,
                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                            15),
                      ),
                    ),
                    child: Text(
                      completed
                          ? "Completed ✅"
                          : "Mark Complete",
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

class _HoverCardState extends State<HoverCard> {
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
          ..scale(hovering ? 1.02 : 1.0),
        child: widget.child,
      ),
    );
  }
}