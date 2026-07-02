


import 'package:go_router/go_router.dart';
import 'package:portfolio/screen/home/about.dart';
import 'package:portfolio/screen/home/certificate.dart';
import 'package:portfolio/screen/home/contact.dart';
import 'package:portfolio/screen/home/home.dart';
import 'package:portfolio/screen/home/project.dart';
import 'package:portfolio/screen/home/resume.dart';


final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const Home(),
    ),
    GoRoute(
      path: '/about',
      builder: (context, state) => const About(),
    ),
    GoRoute(
      path: '/project',
      builder: (context, state) => const Project(),
    ),
    GoRoute(
      path: '/contact',
      builder: (context, state) => const Contact(),
    ),
    GoRoute(
      path: '/certificate',
      builder: (context, state) => const Certificate(),
    ),GoRoute(
  path: '/resume',
  builder: (context, state) => const resume(),
),
  ],
);