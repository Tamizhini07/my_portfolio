import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/screen/home/appbar.dart';

class Project extends StatelessWidget {
  const Project({super.key});

  Widget _projectCard({
    required String title,
    required String description,
  }) {
    return Container(
      width: 420,
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff111C33),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.cyanAccent,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: Text(
              description,
              style: GoogleFonts.openSans(
                color: Colors.white70,
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ),
        ],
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "My Projects",
                    style: GoogleFonts.poppins(
                      color: Colors.cyanAccent,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Here are some of the projects I have designed and developed during my academic journey and internships.",
                    style: GoogleFonts.openSans(
                      color: Colors.white70,
                      fontSize: 18,
                      height: 1.8,
                    ),
                  ),

                  const SizedBox(height: 45),

                  Wrap(
                    spacing: 40,
                    runSpacing: 30,
                    alignment: WrapAlignment.center,
                    children: [
                      _projectCard(
                        title: "VibeBox - OTT Platform",
                        description:
                            "Designed a modern OTT streaming platform in Figma featuring movie categories, search functionality, responsive layouts, and an intuitive user experience.",
                      ),

                      _projectCard(
                        title: "Portfolio Website",
                        description:
                            "Developed a responsive portfolio website using Flutter Web to showcase my education, skills, certificates, projects and contact details.",
                      ),

                      _projectCard(
                        title: "Hospital Management System",
                        description:
                            "Built a Hospital Management System using HTML, CSS, JavaScript and MySQL to manage patients, appointments and medical records.",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          /// Footer
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: 20,
              horizontal: 30,
            ),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Colors.white24,
                  width: 1,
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