import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget navButton(String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
          side: const BorderSide(color: Colors.white54),
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff1E293B),
              Color(0xff0F172A),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [

              /// Top Navigation Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 20,
                ),
                child: Row(
                  children: [

                    const Text(
                      "My Portfolio",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    navButton("About", () {}),
                    navButton("Projects", () {}),
                    navButton("Certificates", () {}),
                    navButton("Contact", () {}),
                  ],
                ),
              ),

              const Spacer(),

              /// Main Content
              Column(
                children: const [

                  Text(
                    "Hello, I'm",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 26,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "THAMIZHINI R",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    "Flutter Developer\nUI/UX Designer\nComputer Science & Design Student",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 22,
                      height: 1.5,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 50),

              Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: [

                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("About Me"),
                  ),

                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Projects"),
                  ),

                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Certificates"),
                  ),

                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Contact"),
                  ),
                ],
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}