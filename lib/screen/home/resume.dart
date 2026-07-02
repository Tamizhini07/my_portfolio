
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class resume extends StatefulWidget {
  const resume({super.key});

  @override
  State<resume> createState() => Resume();
}

class Resume extends State<resume> {
  // Replace this with your Google Drive resume link
  final String resumeLink =
      "https://drive.google.com/file/d/14ZEETM46BKllss-QMy3UO2Pey1xlc3vU/view?usp=drive_link";

  @override
  void initState() {
    super.initState();
    _openResume();
  }

  Future<void> _openResume() async {
    final Uri url = Uri.parse(resumeLink);

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xff0F172A),
      body: Center(
        child: CircularProgressIndicator(
          color: Colors.cyanAccent,
        ),
      ),
    );
  }
}