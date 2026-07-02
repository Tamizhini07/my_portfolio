import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio/screen/home/appbar.dart';

class About extends StatelessWidget {
  const About({super.key});

  Widget skillChip(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.cyanAccent,
        ),
      ),
      child: Text(
        skill,
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xff0F172A),
    appBar: const Appbar1(),

    body: Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(40),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Left Side Image
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Container(
                      height: 420,
                      width: 320,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.cyanAccent,
                          width: 2,
                        ),
                        image: const DecorationImage(
                          image: AssetImage("assets/images/p1.jpeg"),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.cyanAccent,
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 60),

                /// Right Side Details
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Who Am I?",
                        style: GoogleFonts.poppins(
                          color: Colors.cyanAccent,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        "I'm THAMIZHINI R",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 25),

                      Text(
                        "I am a Computer Science and Design student with a strong interest in Flutter Development, UI/UX Design, and Front-End Development. I enjoy creating responsive, user-friendly applications that combine functionality with attractive design.",
                        style: GoogleFonts.openSans(
                          color: Colors.white70,
                          fontSize: 18,
                          height: 1.8,
                        ),
                      ),

                      const SizedBox(height: 35),

                      Text(
                        "Education",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Rajalakshmi Engineering College\nBachelor of Engineering\nComputer Science and Design",
                        style: GoogleFonts.openSans(
                          color: Colors.white70,
                          fontSize: 18,
                          height: 1.8,
                        ),
                      ),

                      const SizedBox(height: 35),

                      Text(
                        "Experience",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "• Retech Solutions Pvt Ltd\n  Full Stack Development Intern\n\n"
                        "• Mojo Software Solutions\n"
                        "  Prompt Engineering",
                        style: GoogleFonts.openSans(
                          color: Colors.white70,
                          fontSize: 18,
                          height: 1.8,
                        ),
                      ),

                      const SizedBox(height: 35),

                      Text(
                        "Technical Skills",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Wrap(
                        spacing: 15,
                        runSpacing: 15,
                        children: [
                          skillChip("Flutter"),
                          skillChip("Dart"),
                          skillChip("UI/UX"),
                          skillChip("Figma"),
                          skillChip("HTML"),
                          skillChip("CSS"),
                          skillChip("Java"),
                          skillChip("Python"),
                          skillChip("JavaScript"),
                          skillChip("MySQL"),
                        ],
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        /// ================= FOOTER =================
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: 20,
          ),
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(
                color: Colors.white24,
              ),
            ),
          ),
          child: Column(
            children: [
             const Text("Designed & Built with ", style: TextStyle(color: Colors.white54, fontSize: 14)),
              const FlutterLogo(size: 16),
              const Text(" Flutter", style: TextStyle(color: Colors.white54, fontSize: 14, fontWeight: FontWeight.bold)),

              

            ],
          ),
        ),
      ],
    ),
  );
}
}