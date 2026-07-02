import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio/screen/home/appbar.dart';

class Certificate extends StatelessWidget {
  const Certificate({super.key});

  Widget certificateCard({
    required String title,
    required String organization,
    required String year,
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
        /// ================= CONTENT =================
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "My Certificates",
                  style: GoogleFonts.poppins(
                    color: Colors.cyanAccent,
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  "These certifications reflect my learning journey and continuous efforts to improve my technical and professional skills.",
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
                  children: [
                    certificateCard(
                      title: "Full Stack Development",
                      organization: "Retech Solutions Pvt Ltd",
                      year: "2025",
                      description:
                          "Completed a Full Stack Development internship and gained practical experience in web development, databases, and responsive UI design.",
                    ),

                    certificateCard(
                      title: "Prompt Engineering",
                      organization: "Mojo Software Solutions",
                      year: "2026",
                      description:
                          "Successfully completed Prompt Engineering training, learning AI prompt design, optimization techniques.",
                    ),

                    certificateCard(
                      title: "UI/UX Design",
                      organization: "Coursera / Udemy",
                      year: "2025",
                      description:
                          "Learned UI/UX principles including wireframing, prototyping, user research, and responsive interface design using Figma.",
                    ),
                  ],
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),

        /// ================= FOOTER =================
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