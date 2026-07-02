import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio/screen/home/appbar.dart';
import 'package:url_launcher/url_launcher.dart';

class Home extends StatelessWidget {
  const Home({super.key});
   Future<void> _launch(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F172A),
      appBar: const Appbar1(),

      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                children: [
                  /// Left Side
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello, I'm",
                          style: GoogleFonts.poppins(
                            color: Colors.cyanAccent,
                            fontSize: 24,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "THAMIZHINI R",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 58,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          width: 600,
                          child: Text(
                            "Motivated Computer Science and Design student seeking a Design Internship to apply my knowledge of UI/UX principles, design thinking, and technical skills while gaining practical industry experience.",
                            style: GoogleFonts.openSans(
                              color: Colors.white70,
                              fontSize: 18,
                              height: 1.8,
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),
OutlinedButton.icon(
                            onPressed: () => _launch("https://drive.google.com/file/d/14ZEETM46BKllss-QMy3UO2Pey1xlc3vU/view?usp=drive_link"),
                            icon: const Icon(Icons.download, size: 18),
                            label: const Text("Download Resume"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF38BDF8),
                              side: const BorderSide(color: Color(0xFF38BDF8)),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        // ElevatedButton.icon(
                        //   onPressed: () {
                        //     context.go('/resume');
                        //   },
                        //   icon: const Icon(Icons.description),
                        //   label: Text(
                        //     "View Resume",
                        //     style: GoogleFonts.poppins(
                        //       fontWeight: FontWeight.w600,
                        //       fontSize: 16,
                        //     ),
                        //   ),
                          
                        //   style: ElevatedButton.styleFrom(
                        //     backgroundColor: Colors.cyanAccent,
                        //     foregroundColor: Colors.black,
                        //     padding: const EdgeInsets.symmetric(
                        //       horizontal: 30,
                        //       vertical: 18,
                        //     ),
                        //     shape: RoundedRectangleBorder(
                        //       borderRadius: BorderRadius.circular(30),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),

                  /// Right Side Image
                  Expanded(
                    child: Center(
                      child: Container(
                        height: 360,
                        width: 280,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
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