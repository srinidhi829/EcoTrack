import 'package:flutter/material.dart';
import '../app_data.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> users = [
      {
        "name": "GreenMaster",
        "points": 1200,
      },
      {
        "name": "EcoHero",
        "points": 980,
      },
      {
        "name": "NatureLover",
        "points": 870,
      },
      {
        "name": "You",
        "points": AppData.ecoPoints,
      },
    ];

    users.sort(
          (a, b) => b["points"].compareTo(a["points"]),
    );

    int yourRank =
        users.indexWhere(
              (user) => user["name"] == "You",
        ) +
            1;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff02110A),
              Color(0xff0A2216),
              Color(0xff143A2B),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  "Leaderboard 🏆",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                leaderboardTile(
                  "🥇",
                  users[0]["name"],
                  users[0]["points"].toString(),
                ),

                leaderboardTile(
                  "🥈",
                  users[1]["name"],
                  users[1]["points"].toString(),
                ),

                leaderboardTile(
                  "🥉",
                  users[2]["name"],
                  users[2]["points"].toString(),
                ),

                const SizedBox(height: 20),

                Card(
                  color: Colors.white.withOpacity(0.08),
                  child: ListTile(
                    leading: const Icon(
                      Icons.person,
                      color: Color(0xff8DFF73),
                    ),
                    title: const Text(
                      "You",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: Text(
                      "${AppData.ecoPoints}",
                      style: const TextStyle(
                        color: Color(0xff8DFF73),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(20),
                    color:
                    Colors.white.withOpacity(0.08),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Your Rank",
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "#$yourRank",
                        style: const TextStyle(
                          color: Color(0xff8DFF73),
                          fontSize: 40,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "${AppData.ecoPoints} Points",
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget leaderboardTile(
      String medal,
      String name,
      String score,
      ) {
    return Card(
      color: Colors.white.withOpacity(0.08),
      child: ListTile(
        leading: Text(
          medal,
          style: const TextStyle(
            fontSize: 28,
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
        trailing: Text(
          score,
          style: const TextStyle(
            color: Color(0xff8DFF73),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}