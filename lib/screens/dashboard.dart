import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String recommendation = "";

  final List<String> recommendations = [
    "Carry a reusable water bottle today.",
    "Switch off lights when leaving a room.",
    "Walk short distances instead of using a vehicle.",
    "Avoid single-use plastic bags.",
    "Use digital notes instead of paper."
  ];

  @override
  void initState() {
    super.initState();
    loadRecommendation();
  }

  void loadRecommendation() {
    final random = Random();

    setState(() {
      recommendation =
      recommendations[random.nextInt(recommendations.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // Background Image
          Positioned.fill(
            child: Image.asset(
              "assets/images/bg.jpg",
              fit: BoxFit.cover,
            ),
          ),

          // Dark Overlay
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.45),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Center(
                    child: Text(
                      "ECOTRACK 🌱",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Good Morning,",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 5),
                  const Text(
                    "Green Warrior 🌿",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      image: const DecorationImage(
                        image: AssetImage("assets/images/bg.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Colors.black.withOpacity(0.35),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "🌍 Save The Planet",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "120 Eco Points Earned",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  HoverCard(
                    child: glassCard(
                      child: Column(
                        children: const [
                          Text(
                            "Eco Score",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "120",
                            style: TextStyle(
                              color: Color(0xff8DFF73),
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Points",
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Your Impact Today",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),

                  HoverCard(
                    child: glassCard(
                      child: const ListTile(
                        leading: Icon(
                          Icons.emoji_events,
                          color: Colors.amber,
                          size: 40,
                        ),
                        title: Text(
                          "Eco Champion",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "Rank #12 this week",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: impactCard(
                          Icons.eco,
                          "CO₂ Saved",
                          "12.5 kg",
                          const Color(0xff8DFF73),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: impactCard(
                          Icons.water_drop,
                          "Water",
                          "45 L",
                          Colors.lightBlueAccent,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: impactCard(
                          Icons.flash_on,
                          "Energy",
                          "2.3 kWh",
                          Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: impactCard(
                          Icons.local_fire_department,
                          "Streak",
                          "5 Days",
                          Colors.orange,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  HoverCard(
                    child: glassCard(
                      child: ListTile(
                        leading: const Icon(
                          Icons.flag,
                          color: Color(0xff8DFF73),
                          size: 35,
                        ),
                        title: const Text(
                          "Today's Challenge",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: const Text(
                          "Avoid Single-Use Plastic",
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  HoverCard(
                    child: glassCard(
                      child: ListTile(
                        leading: const Icon(
                          Icons.smart_toy,
                          color: Color(0xff8DFF73),
                          size: 35,
                        ),
                        title: const Text(
                          "AI Recommendation",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          recommendation,
                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                        trailing: IconButton(
                          onPressed: loadRecommendation,
                          icon: const Icon(
                            Icons.refresh,
                            color: Color(0xff8DFF73),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget impactCard(
      IconData icon,
      String title,
      String value,
      Color iconColor,
      ) {
    return HoverCard(
      child: glassCard(
        child: Column(
          children: [
            Icon(
              icon,
              color: iconColor,
              size: 36,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            LinearProgressIndicator(
              value: 0.8,
              backgroundColor: Colors.white24,
              color: iconColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 15,
          sigmaY: 15,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Colors.white.withOpacity(0.12),
            border: Border.all(
              color: Colors.white.withOpacity(0.18),
            ),
          ),
          child: child,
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
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovering = true),
      onExit: (_) => setState(() => hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.identity()
          ..scale(hovering ? 1.02 : 1.0),
        child: widget.child,
      ),
    );
  }
}