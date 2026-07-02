import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/screen/home/appbar.dart';
import 'package:url_launcher/url_launcher.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});

  Widget contactCard({
  required IconData icon,
  required String title,
  required String value,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Container(
      width: 420,
      height: 180,
      padding: const EdgeInsets.all(20),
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
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Colors.cyanAccent,
            size: 42,
          ),
          const SizedBox(height: 15),
          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            textAlign: TextAlign.center,
            style: GoogleFonts.openSans(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),
        ],
      ),
    ),
  );
}

  Widget textField(String hint, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: const Color(0xff111C33),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.cyanAccent.withOpacity(0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.cyanAccent,
          ),
        ),
      ),
    );
  }
Future<void> _launch(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }
  Future<void> _launchEmail() async {
  final Uri emailUri = Uri(
    scheme: 'mailto',
    path: 'thamizhini.r.2024.csd@rajalakshmi.edu.in',
  );

  if (!await launchUrl(emailUri)) {
    throw Exception('Could not launch email');
  }
}
Future<void> openGmail() async {
  final Uri gmailUri = Uri.parse(
    'https://mail.google.com/mail/?view=cm&fs=1&to=thamizhini.r.2024.csd@rajalakshmi.edu.in',
  );

  await launchUrl(
    gmailUri,
    mode: LaunchMode.externalApplication,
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
                    "Get In Touch",
                    style: GoogleFonts.poppins(
                      color: Colors.cyanAccent,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Feel free to contact me for internships, collaborations, freelance work or project discussions.",
                    style: GoogleFonts.openSans(
                      color: Colors.white70,
                      fontSize: 18,
                      height: 1.8,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Wrap(
  spacing: 40,
  runSpacing: 30,
  children: [
    contactCard(
      icon: Icons.email_outlined,
      title: "Email",
      value: "thamizhini.r.2024.csd@rajalakshmi.edu.in",
      onTap: () {
        // _launch("mailto:thamizhinisumathir@gmail.com");
        onTap: _launchEmail;
         
      },
    ),

    contactCard(
      icon: Icons.phone_outlined,
      title: "Phone",
      value: "+91 9876543210",
      onTap: () {
        _launch("tel:+919876543210");
      },
    ),

    contactCard(
      icon: Icons.code,
      title: "GitHub",
      value: "github.com/Tamizhini07",
      onTap: () {
        _launch("https://github.com/Tamizhini07");
      },
    ),
  ],
),

                  const SizedBox(height: 50),

            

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