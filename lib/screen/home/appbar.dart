import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Appbar1 extends StatelessWidget implements PreferredSizeWidget {
  const Appbar1({super.key});
   @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
        backgroundColor: const Color(0xff0F172A),
        elevation: 0,

        title: Text(
        
          "My Portfolio",
          style: GoogleFonts.playfairDisplay(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          TextButton(
            onPressed: () => context.go('/'),
            child: Text(
              "Home",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () => context.go('/about'),
            child: Text(
              "About",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          TextButton(
            onPressed: () => context.go('/project'),
            child: Text(
              "Project",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          TextButton(
            onPressed: () => context.go('/certificate'),
            child: Text(
              "Certificate",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          TextButton(
            onPressed: () => context.go('/contact'),
            child: Text(
              "Contact",
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(width: 20),
        ],
      );
  }
}